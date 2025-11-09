#!/usr/bin/env bash
set -euo pipefail

# ----------------------------------------------------------------------
# 1. Locate the repo root (where this script lives)
# ----------------------------------------------------------------------
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$REPO_ROOT"

# ----------------------------------------------------------------------
# 2. Load the (single) config file
# ----------------------------------------------------------------------
CONFIG="$REPO_ROOT/python_processor/resources/config/config.yaml"
if [[ ! -f "$CONFIG" ]]; then
  echo "ERROR: Config not found: $CONFIG" >&2
  exit 1
fi

# ----------------------------------------------------------------------
# 3. Extract the *hard-coded* data directory
# ----------------------------------------------------------------------
DATA_DIR="$(python -c "
import yaml, sys
c = yaml.safe_load(open('$CONFIG'))
print(c['paths']['data_dir'])
")"

if [[ -z "$DATA_DIR" || ! -d "$DATA_DIR" ]]; then
  echo "ERROR: data_dir is missing or does not exist: $DATA_DIR" >&2
  exit 1
fi

echo "Data directory : $DATA_DIR"
echo "Config file    : $CONFIG"

# ----------------------------------------------------------------------
# 4. Export for Python scripts
# ----------------------------------------------------------------------
export LAHMAN_DATA_DIR="$DATA_DIR"
export LAHMAN_CONFIG="$CONFIG"

# ----------------------------------------------------------------------
# 5. Run the ETL (no venv, assumes pyyaml is installed globally)
# ----------------------------------------------------------------------
echo "1. Generating schema..."
python "$REPO_ROOT/python_processor/src/generate_schema.py"

echo "2. Pre-processing CSVs..."
python "$REPO_ROOT/python_processor/src/csv_preprocessor.py" --config "$CONFIG"

echo "3. Generating import.sql..."
python "$REPO_ROOT/python_processor/src/generate_copy_sql.py"

echo "4. Loading into PostgreSQL..."
DB_CONN=$(python -c "
import yaml, os
c = yaml.safe_load(open(os.getenv('LAHMAN_CONFIG')))
print(f'-h {c['database']['host']} -p {c['database']['port']} -U {c['database']['user']} {c['database']['name']}')
")
psql $DB_CONN -f "$DATA_DIR/schema/lahman_structure.sql"
psql $DB_CONN -f "$DATA_DIR/schema/import.sql"

echo "ETL COMPLETE"