#!/usr/bin/env python3
"""
Generate import.sql with \copy commands.
"""
import csv
import os
import yaml
from pathlib import Path

def quote_column_if_needed(col_name: str) -> str:
    """
    Quotes a column name in double quotes if it starts with a digit, 
    which is required by PostgreSQL for numeric-starting identifiers 
    like '2B' and '3B'.
    """
    # Check if the column name starts with a digit and is not already quoted.
    # Note: We rely on the raw CSV header being unquoted here.
    if col_name and col_name[0].isdigit():
        return f'"{col_name}"'
    return col_name

def main():
    cfg = yaml.safe_load(Path(os.getenv("LAHMAN_CONFIG")).read_text())
    data_dir = Path(cfg["paths"]["data_dir"]).expanduser().resolve()
    clean_dir = data_dir / cfg["paths"]["clean_csv_dir"]
    schema_dir = data_dir / cfg["paths"]["schema_dir"]
    out_file = schema_dir / "import.sql"

    with out_file.open("w") as f:
        f.write("-- Auto-generated \\copy commands\n")
        f.write("\\set ON_ERROR_STOP on\n\n")  # ← CRITICAL
        for csv_path in sorted(clean_dir.glob("*.csv")):
            table = csv_path.stem.lower()
            with csv_path.open() as cf:
                header = next(csv.reader(cf))
                
                # Apply quoting to the header names before joining
                quoted_header = [quote_column_if_needed(col) for col in header]
                cols = ", ".join(quoted_header)
                
            path_str = str(csv_path).replace("'", "''")  # escape single quotes
            
            # The 'cols' variable now correctly includes quoted names like "2B"
            f.write(f"\\copy {table} ({cols}) FROM '{path_str}' WITH (FORMAT CSV, HEADER TRUE)\n")
            
    print(f"Generated: {out_file}")

if __name__ == "__main__":
    main()