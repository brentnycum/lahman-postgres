#!/usr/bin/env python3
"""
Generate lahman_structure.sql with surrogate keys.
"""
import os
import yaml
from pathlib import Path

TABLES = {
    "AllstarFull": {
        "columns": [
            ("playerID", "varchar(10)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("gameNum", "int", ""),
            ("gameID", "varchar(12)", ""),
            ("teamID", "varchar(3)", ""),
            ("lgID", "varchar(3)", ""),
            ("GP", "int", ""),
            ("startingPos", "int", ""),
        ],
        "indexes": ["playerID", "yearID"]
    },
    # Add more tables here
}

def main():
    cfg_path = Path(os.getenv("LAHMAN_CONFIG"))
    cfg = yaml.safe_load(cfg_path.read_text())
    data_dir = Path(cfg["paths"]["data_dir"]).expanduser().resolve()
    schema_dir = data_dir / cfg["paths"]["schema_dir"]
    schema_dir.mkdir(parents=True, exist_ok=True)
    out_file = schema_dir / "lahman_structure.sql"

    with out_file.open("w") as f:
        f.write("-- Auto-generated schema with surrogate keys\n")
        f.write("BEGIN;\n\n")

        for table, spec in TABLES.items():
            t = table.lower()
            pk = f"{t}_id"
            f.write(f"DROP TABLE IF EXISTS {t} CASCADE;\n")
            f.write(f"CREATE TABLE {t} (\n")
            f.write(f"    {pk} BIGSERIAL PRIMARY KEY,\n")
            for col, typ, null in spec["columns"]:
                f.write(f"    {col} {typ} {null}".strip() + ",\n")
            f.write(");\n\n")

            if "indexes" in spec:
                idx_name = f"idx_{t}_" + "_".join(spec["indexes"])
                cols = ", ".join(spec["indexes"])
                f.write(f"CREATE INDEX {idx_name} ON {t} ({cols});\n\n")

        f.write("COMMIT;\n")

    print(f"Generated: {out_file}")

if __name__ == "__main__":
    main()