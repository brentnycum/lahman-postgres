#!/usr/bin/env bash
set -euo pipefail

# ----------------------------------------------------------------------
# 1. Locate repo root
# ----------------------------------------------------------------------
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"

# ----------------------------------------------------------------------
# 2. Load config
# ----------------------------------------------------------------------
CONFIG="$REPO_ROOT/python_processor/resources/config/config.yaml"
if [[ ! -f "$CONFIG" ]]; then
  echo "ERROR: Config not found: $CONFIG" >&2
  exit 1
fi

# ----------------------------------------------------------------------
# 3. Extract data_dir from config
# ----------------------------------------------------------------------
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
# 4. Export for Python
# ----------------------------------------------------------------------
export LAHMAN_DATA_DIR="$DATA_DIR"
export LAHMAN_CONFIG="$CONFIG"

# ----------------------------------------------------------------------
# 5. Run ETL (assumes pyyaml installed globally)
# ----------------------------------------------------------------------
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