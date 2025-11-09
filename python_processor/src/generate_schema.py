#!/usr/bin/env python3
"""
Generate lahman_structure.sql with surrogate keys.
NO TRAILING COMMA.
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
    "Appearances": {
    "columns": [
        ("yearID", "int", "NOT NULL"),
        ("teamID", "varchar(3)", "NOT NULL"),
        ("playerID", "varchar(10)", "NOT NULL"),
        ("G_all", "int", ""),
        ("GS", "int", ""),
        ("G_batting", "int", ""),
        ("G_defense", "int", ""),
        ("G_p", "int", ""),
        ("G_c", "int", ""),
        ("G_1b", "int", ""),
        ("G_2b", "int", ""),
        ("G_3b", "int", ""),
        ("G_ss", "int", ""),
        ("G_lf", "int", ""),
        ("G_cf", "int", ""),
        ("G_rf", "int", ""),
        ("G_of", "int", ""),
        ("G_dh", "int", ""),
        ("G_ph", "int", ""),
        ("G_pr", "int", ""),
        ("lgID", "varchar(3)", ""),  # ← FIXED: varchar(3)
        ],
        "indexes": ["playerID", "yearID"]
    }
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

            # Write columns, NO TRAILING COMMA
            col_lines = []
            for col, typ, null in spec["columns"]:
                line = f"    {col} {typ} {null}".strip()
                col_lines.append(line)
            f.write(",\n".join(col_lines) + "\n")  # ← NO COMMA AFTER LAST

            f.write(");\n\n")

            if "indexes" in spec:
                idx_name = f"idx_{t}_" + "_".join(spec["indexes"])
                cols = ", ".join(spec["indexes"])
                f.write(f"CREATE INDEX {idx_name} ON {t} ({cols});\n\n")

        f.write("COMMIT;\n")

    print(f"Generated: {out_file}")

if __name__ == "__main__":
    main()