#!/usr/bin/env bash
set -euo pipefail



# Function to keep the window open on error
pause_on_error() {
  echo -e "\n!!! SCRIPT FAILED !!!"
  read -p "Press [Enter] to see the terminal and close this window..."
}
trap pause_on_error ERR

# ----------------------------------------------------------------------
# 1. Locate repo root
# ----------------------------------------------------------------------
echo "Step 1. repo root"
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
echo "repo root is $REPO_ROOT"
cd "$REPO_ROOT"

# ----------------------------------------------------------------------
# 2. Load config
# ----------------------------------------------------------------------
echo "Step 2. Load Config"
CONFIG="$REPO_ROOT/python_processor/resources/config/config.yaml"
if [[ ! -f "$CONFIG" ]]; then
  echo "ERROR: Config not found: $CONFIG" >&2
  exit 1
fi

export LAHMAN_CONFIG="$CONFIG"

# ----------------------------------------------------------------------
# 3. Extract data_dir from config
# ----------------------------------------------------------------------
echo "Step 3. Get data dir from config"
DATA_DIR="$(python3 -c "
import yaml, sys
c = yaml.safe_load(open('$CONFIG'))
print(c['paths']['data_dir'])
")"

if [[ -z "$DATA_DIR" || ! -d "$DATA_DIR" ]]; then
  echo "ERROR: data_dir is missing or invalid: $DATA_DIR" >&2
  exit 1
fi

echo "Data directory : $DATA_DIR"
echo "Config file    : $CONFIG"


# ----------------------------------------------------------------------
# 4. Run ETL (assumes pyyaml installed globally)
# ----------------------------------------------------------------------
echo "Step 4. Run ETL"

echo "1. Generating schema..."
python3 "$REPO_ROOT/python_processor/src/generate_schema.py"

echo "2. Preprocessing CSVs..."
python3 "$REPO_ROOT/python_processor/src/csv_preprocessor.py"

echo "3. Generating import.sql..."
python3 "$REPO_ROOT/python_processor/src/generate_copy_sql.py"

echo "4. Loading into PostgreSQL..."
DB_CONN=$(python3 -c "
import yaml, os
c = yaml.safe_load(open(os.getenv('LAHMAN_CONFIG')))
print(f'-h {c[\"database\"][\"host\"]} -p {c[\"database\"][\"port\"]} -U {c[\"database\"][\"user\"]} {c[\"database\"][\"name\"]}')
")
psql $DB_CONN -f "$DATA_DIR/schema/lahman_structure.sql"
psql $DB_CONN -f "$DATA_DIR/schema/import.sql"

echo "ETL COMPLETE"


# ----------------------------------------------------------------------
# 5. Loading into PostgreSQL (Improved Logging)
# ----------------------------------------------------------------------
echo "5. Loading into PostgreSQL..."

# Extract DB credentials directly using the $CONFIG bash variable
# Note: we use double-quotes for the python command so we can inject $CONFIG
DB_CONN=$(python3 -c "
import yaml
with open('$CONFIG') as f:
    c = yaml.safe_load(f)
db = c['database']
# We force -h localhost if host is empty/not set to avoid Peer Auth issues
host = db.get('host') or 'localhost'
print(f'-h {host} -p {db.get(\"port\", 5432)} -U {db[\"user\"]} {db[\"name\"]}')
")

echo "Connection string generated: psql $DB_CONN"

# Ensure the logs directory exists
mkdir -p "$DATA_DIR/logs"
PSQL_LOG="$DATA_DIR/logs/postgresql_import.log"

echo "Running SQL imports. Check $PSQL_LOG for details."

# Combine schema and import into one stream
{
  cat "$DATA_DIR/schema/lahman_structure.sql"
  cat "$DATA_DIR/schema/import.sql"
} | psql $DB_CONN --set ON_ERROR_STOP=on 2>&1 | tee "$PSQL_LOG"

if [ ${PIPESTATUS[1]} -eq 0 ]; then
  echo "ETL COMPLETE"
else
  echo "ERROR: PostgreSQL import failed. Check $PSQL_LOG"
  exit 1
fi


