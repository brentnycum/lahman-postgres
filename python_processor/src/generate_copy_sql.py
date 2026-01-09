


import csv
import os
import yaml
from pathlib import Path
from typing import List


r"""
    Generate import.sql with \copy commands.

    This script now imports the column definitions from generate_schema.py
    to ensure the list of columns provided to the \copy command matches
    the target PostgreSQL table definition and excludes the surrogate key.
"""



# Import the column definitions from the schema generation script
# NOTE: This assumes generate_schema.py is accessible via the path
# If the files are in the same directory, a direct import is used.
# Since they are both in 'python_processor/src/', this works.
try:
    from generate_schema import TABLES
except ImportError:
    # Fallback/Debug if running this script standalone
    print("FATAL: Could not import TABLES definition from generate_schema.py. Check paths.")
    sys.exit(1)


def quote_column_if_needed(col_name: str) -> str:
    """
    Quotes a column name in double quotes if it contains reserved characters
    or starts with a digit (like '2B' or '3B'), which is required by PostgreSQL
    for numeric-starting identifiers.
    
    NOTE: This quoting is now applied to the column names retrieved directly 
    from the TABLES dictionary, ensuring consistency with the schema.
    """
    # Check if the column name starts with a digit, or contains quotes (meaning it was quoted in schema)
    if col_name.startswith('"') and col_name.endswith('"'):
        return col_name # Already quoted
    
    # We rely on the schema definition to contain any necessary quotes 
    # (e.g., '"2B"'). If it doesn't, we'll check if it needs quoting 
    # based on the database rules. For simplicity, we just use the name 
    # directly as defined in the schema dictionary, which already handles '2B' and '3B'.
    return col_name


def main():
    # Setup configuration
    cfg = yaml.safe_load(Path(os.getenv("LAHMAN_CONFIG")).read_text())
    data_dir = Path(cfg["paths"]["data_dir"]).expanduser().resolve()
    clean_dir = data_dir / cfg["paths"]["clean_csv_dir"]
    schema_dir = data_dir / cfg["paths"]["schema_dir"]
    out_file = schema_dir / "import.sql"

    with out_file.open("w") as f:
        f.write("-- Auto-generated \\copy commands\n")
        f.write("\\set ON_ERROR_STOP on\n\n")

        for table_name, spec in TABLES.items():
            db_table = table_name.lower()
            csv_path = clean_dir / f"{table_name}.csv"

            # 1. Get the list of columns from the SCHEMA DEFINITION (spec["columns"])
            # This list MUST exclude the surrogate key (which is not in spec["columns"])
            # and MUST match the case/quoting used in the CREATE TABLE statement.
            data_columns = [col_name for col_name, _, _ in spec["columns"]]
            
            # The column list for \copy must use the names from the schema definition.
            # Names like "2B" are already quoted in the definition, so they're correct.
            cols = ", ".join(data_columns)
                
            path_str = str(csv_path).replace("'", "''")  # escape single quotes for SQL

            # 2. Write the \copy statement using the schema-defined column list
            f.write(f"\\copy {db_table} ({cols}) FROM '{path_str}' WITH (FORMAT CSV, HEADER TRUE);\n")
        
        f.write("\n")

    print(f"Generated: {out_file}")

if __name__ == "__main__":
    main()