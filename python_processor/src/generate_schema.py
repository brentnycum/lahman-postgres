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
            ("lgID", "varchar(3)", ""), # <-- FIXED to varchar(3)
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
    },
    "AwardsManagers": {
        "columns":[
        ("playerID", "varchar(30)", "NOT NULL"),
        ("awardID", "varchar(125)", "NOT NULL"),
        ("yearID", "int", "NOT NULL"),
        ("lgID", "varchar(3)", "NOT NULL"), # <-- FIXED to varchar(3)
        ("tie", "varchar(1)", ""),
        ("notes", "varchar(100)", "")
    ],
        "indexes": ["playerID", "yearID"]

    },
    "AwardsPlayers": {
        "columns":[
        ("playerID", "varchar(30)", "NOT NULL"),
        ("awardID", "varchar(125)", "NOT NULL"),
        ("yearID", "int", "NOT NULL"),
        ("lgID", "varchar(3)", ""), # <-- FIXED to varchar(3)
        ("tie", "varchar(1)", ""),
        ("notes", "varchar(100)", "")
    ],
        "indexes": ["playerID", "yearID"]

    },
    "AwardsShareManagers": {
        "columns":[
        ("awardID", "varchar(125)", "NOT NULL"),
        ("yearID", "int", "NOT NULL"),
        ("lgID", "varchar(3)", ""), # <-- FIXED to varchar(3)
        ("playerID", "varchar(30)", "NOT NULL"),
        ("pointsWon", "int", "NOT NULL"),
        ("pointsMax", "int", "NOT NULL"),
        ("votesFirst", "int", "NOT NULL")

    ],
        "indexes": ["awardID", "yearID"]

    },
    "AwardsSharePlayers": {
        "columns":[
        ("awardID", "varchar(125)", "NOT NULL"),
        ("yearID", "int", "NOT NULL"),
        ("lgID", "varchar(3)", ""), # <-- FIXED to varchar(3)
        ("playerID", "varchar(30)", "NOT NULL"),
        ("pointsWon", "int", "NOT NULL"),
        ("pointsMax", "int", "NOT NULL"),
        ("votesFirst", "int", "")

    ],
        "indexes": ["awardID", "yearID"]

    },
    "Batting": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("stint", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),

            # League ID
            ("lgID", "varchar(3)", ""), # <-- Already varchar(3)

            # Batting Statistics (QUOTED 2B and 3B to avoid SQL parsing errors)
            ("G", "int", ""),
            ("G_batting", "int", ""),
            ("AB", "int", ""),
            ("R", "int", ""),
            ("H", "int", ""),
            ('"2B"', "int", ""),        # <-- FIX: Quoted
            ('"3B"', "int", ""),        # <-- FIX: Quoted
            ("HR", "int", ""),
            ("RBI", "int", ""),
            ("SB", "int", ""),
            ("CS", "int", ""),
            ("BB", "int", ""),
            ("SO", "int", ""),
            ("IBB", "int", ""),
            ("HBP", "int", ""),
            ("SH", "int", ""),
            ("SF", "int", ""),
            ("GIDP", "int", ""),
            ("G_old", "int", "")
        ],
        "indexes": ["playerID", "yearID", "stint"]
    },
    "BattingPost": {
        "columns":[
            # Core Primary Key Components
            ("yearID", "int", "NOT NULL"),
            ("round", "varchar(20)", "NOT NULL"), # Postseason round identifier
            ("playerID", "varchar(30)", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),

            # League ID
            ("lgID", "varchar(3)", ""), # <-- Already varchar(3)

            # Batting Statistics (QUOTED 2B and 3B to avoid SQL parsing errors)
            ("G", "int", ""),
            ("AB", "int", ""),
            ("R", "int", ""),
            ("H", "int", ""),
            ('"2B"', "int", ""),        # <-- Quoted
            ('"3B"', "int", ""),        # <-- Quoted
            ("HR", "int", ""),
            ("RBI", "int", ""),
            ("SB", "int", ""),
            ("CS", "int", ""),
            ("BB", "int", ""),
            ("SO", "int", ""),
            ("IBB", "int", ""),
            ("HBP", "int", ""),
            ("SH", "int", ""),
            ("SF", "int", ""),
            ("GIDP", "int", "")
        ],
        "indexes": ["playerID", "yearID", "round"]
    },
    "CollegePlaying": {
        "columns":[
        ("playerID", "varchar(30)", "NOT NULL"),
        ("schoolID", "varchar(25)", "NOT NULL"),
        ("yearID", "int", ""),

    ],
        "indexes": ["playerID", "yearID"]

    },
    "Fielding": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("stint", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            
            # Additional Key/Grouping columns
            ("lgID", "varchar(3)", ""), # <-- Already varchar(3)
            ("POS", "varchar(2)", "NOT NULL"), # Position played (e.g., '1B', 'P', 'SS')
            
            # Fielding Statistics
            ("G", "int", ""),
            ("GS", "int", ""),
            ("InnOuts", "int", ""), # Innings played (measured in outs)
            ("PO", "int", ""),      # Putouts
            ("A", "int", ""),       # Assists
            ("E", "int", ""),       # Errors
            ("DP", "int", ""),      # Double Plays
            ("PB", "int", ""),      # Passed Balls (Catcher only)
            ("WP", "int", ""),      # Wild Pitches (Pitcher only)
            ("SB", "int", ""),      # Stolen Bases allowed
            ("CS", "int", ""),      # Caught Stealing
            ("ZR", "int", ""),      # Zone Rating
        ],
        # Fielding is typically indexed by player, year, stint, and position
        "indexes": ["playerID", "yearID", "stint", "POS"]
    },
    "FieldingOF": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("stint", "int", "NOT NULL"),
            ("Glf", "int", ""),
            ("Gcf", "int", ""),
            ("Grf", "int", "")

      
        ],
        "indexes": ["playerID", "yearID", "stint"]
    },
    "FieldingOFSplit": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("stint", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            
            # Additional Key/Grouping columns
            ("lgID", "varchar(3)", ""), 
            ("POS", "varchar(2)", "NOT NULL"), # Position ('LF', 'CF', 'RF')
            
            # Fielding Statistics
            ("G", "int", ""),
            ("GS", "int", ""),
            ("InnOuts", "int", ""), 
            ("PO", "int", ""),      
            ("A", "int", ""),       
            ("E", "int", ""),       
            ("DP", "int", ""),      
            ("PB", "int", ""),      
            ("WP", "int", ""),      
            ("SB", "int", ""),      
            ("CS", "int", ""),      
            ("ZR", "int", ""),      
        ],
        "indexes": ["playerID", "yearID", "stint", "POS"]
    },
    "FieldingPost": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            ("lgID", "varchar(3)", ""),
            ("round", "varchar(20)", "NOT NULL"), # Postseason round identifier
            
            # Additional Key/Grouping columns
            ("POS", "varchar(2)", "NOT NULL"), # Position played (e.g., '1B', 'P', 'SS')
            
            # Fielding Statistics
            ("G", "int", ""),
            ("GS", "int", ""),
            ("InnOuts", "int", ""), # Innings played (measured in outs)
            ("PO", "int", ""),      # Putouts
            ("A", "int", ""),       # Assists
            ("E", "int", ""),       # Errors
            ("DP", "int", ""),      # Double Plays
            ("TP", "int", ""),      # Triple Plays (Postseason specific)
            ("PB", "int", ""),      # Passed Balls (Catcher only)
            ("SB", "int", ""),      # Stolen Bases allowed
            ("CS", "int", ""),      # Caught Stealing
        ],
        # Fielding is typically indexed by player, year, round, and position
        "indexes": ["playerID", "yearID", "round", "POS"]
    },
    "HallOfFame": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("votedBy", "varchar(60)", "NOT NULL"), # Voting body (e.g., BBWAA, Veterans)
            
            # Voting results
            ("ballots", "int", ""),      # Total ballots cast
            ("needed", "int", ""),       # Votes needed for induction
            ("votes", "int", ""),        # Actual votes received
            ("inducted", "varchar(1)", ""),  # 'Y' if inducted
            ("category", "varchar(20)", ""), # Category (e.g., Player, Manager)
            ("needed_note", "varchar(130)", ""), # Note on needed votes (e.g., 75%)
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
                idx_name = f"idx_{t}_" + "_".join([c.strip('"') for c in spec["indexes"]])
                # Note: PostgreSQL will implicitly quote columns in the INDEX definition
                # if they were quoted in the table definition, but listing them without
                # quotes in the python list works because they are not numeric.
                # However, since we now have quotes in the source data, we should strip them
                # for index naming clarity, but ensure the column list for CREATE INDEX uses
                # the (potentially quoted) name.
                cols = ", ".join(spec["indexes"])
                f.write(f"CREATE INDEX {idx_name} ON {t} ({cols});\n\n")

        f.write("COMMIT;\n")

    print(f"Generated: {out_file}")

if __name__ == "__main__":
    main()