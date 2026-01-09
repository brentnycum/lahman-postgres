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
        ("lgID", "varchar(3)", ""),  # ← FIXED: varchar(3)
        ("playerID", "varchar(25)", "NOT NULL"),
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
            ("playerID", "varchar(30)", "NOT NULL"), # 1
            ("yearID", "int", "NOT NULL"),           # 2
            ("stint", "int", "NOT NULL"),            # 3
            ("teamID", "varchar(3)", "NOT NULL"),    # 4
            ("lgID", "varchar(3)", ""),              # 5
            ("G", "int", ""),                        # 6
            ("AB", "int", ""),                       # 7
            ("R", "int", ""),                        # 8
            ("H", "int", ""),                        # 9
            ('"2B"', "int", ""),                     # 10
            ('"3B"', "int", ""),                     # 11
            ("HR", "int", ""),                       # 12
            ("RBI", "int", ""),                      # 13
            ("SB", "int", ""),                       # 14
            ("CS", "int", ""),                       # 15
            ("BB", "int", ""),                       # 16
            ("SO", "int", ""),                       # 17
            ("IBB", "int", ""),                      # 18
            ("HBP", "int", ""),                      # 19
            ("SH", "int", ""),                       # 20
            ("SF", "int", ""),                       # 21
            ("GIDP", "int", "")                      # 22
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
            ("needed_note", "varchar(130)", ""), # <-- UPDATED: Width set to 130
        ],
        "indexes": ["playerID", "yearID"]
    },
    "HomeGames": {
        "columns":[
            # Core Primary Key Components
            ("yearkey", "int", "NOT NULL"),
            ("leaguekey", "varchar(3)", "NOT NULL"), 
            ("teamkey", "varchar(3)", "NOT NULL"), 
            ("parkkey", "varchar(30)", "NOT NULL"), # Identifier for the stadium

            # Span and Game counts
            ("spanfirst", "date", "NOT NULL"), # First date of games in this span
            ("spanlast", "date", "NOT NULL"),  # Last date of games in this span
            ("games", "int", "NOT NULL"),      # Number of games played
            ("openings", "int", "NOT NULL"),   # Number of ticket openings/dates
            ("attendance", "int", "NOT NULL"), # Total attendance for the span
        ],
        # Composite index on the key components
        "indexes": ["yearkey", "leaguekey", "teamkey", "parkkey"]
    },
    "Managers": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            
            # !!! FIX APPLIED HERE: Moved lgID before inseason to match CSV order !!!
            ("lgID", "varchar(3)", ""),           # League ID (up to 3 characters)
            ("inseason", "int", "NOT NULL"), # Stint number (1, 2, 3...)

            ("G", "int", ""),           # Games managed
            ("W", "int", ""),           # Wins
            ("L", "int", ""),           # Losses
            ("rank", "int", ""),        # Team's rank in the league
            ("plyrMgr", "varchar(1)", "") # Player manager flag ('Y' or null)
        ],
        # Composite index for core key
        "indexes": ["playerID", "yearID", "inseason"]
    },
    "ManagersHalf": {
        "columns":[
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            ("lgID", "varchar(3)", ""),  
            ("inseason", "int", ""),            # Stint number
            ("half", "int", "NOT NULL"),        # Half of the season (1 or 2)
            ("G", "int", ""),                   # Games managed in the half
            ("W", "int", ""),                   # Wins
            ("L", "int", ""),                   # Losses
            ("rank", "int", ""),                # Team's rank in the half
            
            
            # Performance Data
            
        ],
        # Composite index for core key
        "indexes": ["playerID", "yearID", "half"]
    },
    "Parks": {
        "columns":[
            ("ID", "int", "NOT NULL"),
            # Core Primary Key Components
            ("parkalias", "varchar(255)", ""), # <-- Allows NULL
            ("parkkey", "varchar(30)", "NOT NULL"),
            
            # Park Information
            ("parkname", "varchar(255)", "NOT NULL"),
            
            ("city", "varchar(100)", "NOT NULL"),
            ("state", "varchar(100)", ""), # <-- Allows NULL
            ("country", "varchar(100)", "NOT NULL"),
        ],
        # Index on the primary identifier
        "indexes": ["parkkey"]
    },
    "People": {
        "columns": [
            ("ID", "int", "NOT NULL"),
            ("playerID", "varchar(30)", "NOT NULL"),
            ("birthYear", "int", ""),
            ("birthMonth", "int", ""),
            ("birthDay", "int", ""),
            ("birthCity", "varchar(50)", ""),
            
            ("birthCountry", "varchar(50)", ""),
            ("birthState", "varchar(50)", ""),
            
            ("deathYear", "int", ""),
            ("deathMonth", "int", ""),
            ("deathDay", "int", ""),
            ("deathCountry", "varchar(50)", ""),
            ("deathState", "varchar(50)", ""),
            ("deathCity", "varchar(50)", ""),
            ("nameFirst", "varchar(100)", ""),
            ("nameLast", "varchar(100)", ""),
            ("nameGiven", "varchar(255)", ""),
            ("weight", "int", ""),
            ("height", "int", ""),
            ("bats", "varchar(1)", ""),
            ("throws", "varchar(1)", ""),
            ("debut", "date", ""),
            ("bbrefID", "varchar(10)", ""),
            ("finalGame", "date", ""),
            ("retroID", "varchar(10)", "")
            
        ],
        "indexes": ["playerID"]
    },
    "Pitching": {
        "columns": [
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("stint", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            ("lgID", "varchar(3)", ""),
            ("W", "int", ""),
            ("L", "int", ""),
            ("G", "int", ""),
            ("GS", "int", ""),
            ("CG", "int", ""),
            ("SHO", "int", ""),
            ("SV", "int", ""),
            ("IPouts", "int", ""),
            ("H", "int", ""),
            ("ER", "int", ""),
            ("HR", "int", ""),
            ("BB", "int", ""),
            ("SO", "int", ""),
            ("BAOpp", "real", ""), # Batting Average Against (Using 'real' for floating point)
            ("ERA", "real", ""),     # Earned Run Average (Using 'real' for floating point)
            ("IBB", "int", ""),
            ("WP", "int", ""),
            ("HBP", "int", ""),
            ("BK", "int", ""),
            ("BFP", "int", ""),
            ("GF", "int", ""),
            ("R", "int", ""),
            ("SH", "int", ""),
            ("SF", "int", ""),
            ("GIDP", "int", "")
        ],
        "indexes": ["playerID", "yearID", "stint"]
    },
    "PitchingPost": {
        "columns": [
            # Core Primary Key Components
            ("playerID", "varchar(30)", "NOT NULL"),
            ("yearID", "int", "NOT NULL"),
            ("round", "varchar(20)", "NOT NULL"), # Postseason round identifier
            ("teamID", "varchar(3)", "NOT NULL"),
            
            # League ID
            ("lgID", "varchar(3)", ""), 
            
            # Pitching Statistics (Non-nullable or generally non-nullable stats)
            ("W", "int", ""),
            ("L", "int", ""),
            ("G", "int", ""),
            ("GS", "int", ""),
            ("CG", "int", ""),
            ("SHO", "int", ""),
            ("SV", "int", ""),
            ("IPouts", "int", ""),
            ("H", "int", ""),
            ("ER", "int", ""),
            ("HR", "int", ""),
            ("BB", "int", ""),
            ("SO", "int", ""),
            
            # Nullable Pitching Statistics (as requested)
            ("BAOpp", "real", ""),     # Batting Average Against (Using 'real' for floating point)
            ("ERA", "real", ""),       # Earned Run Average (Using 'real' for floating point)
            ("IBB", "int", ""),
            ("WP", "int", ""),
            ("HBP", "int", ""),
            ("BK", "int", ""),
            ("BFP", "int", ""),
            ("GF", "int", ""),
            ("R", "int", ""),
            ("SH", "int", ""),
            ("SF", "int", ""),
            ("GIDP", "int", "")
        ],
        "indexes": ["playerID", "yearID", "round"]
    },
    "Salaries": {
        "columns": [
            # Core Primary Key Components
            ("yearID", "int", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            ("lgID", "varchar(3)", "NOT NULL"), 
            ("playerID", "varchar(30)", "NOT NULL"),
            
            # Salary Data
            ("salary", "bigint", "NOT NULL") # Salary is a large integer (or bigint)
        ],
        "indexes": ["yearID", "teamID", "playerID"]
    },
    "Schools": {
        "columns": [
            # Core Primary Key Component
            ("schoolID", "varchar(25)", "NOT NULL"), # Identifier for the school
            
            # School Information
            ("name_full", "varchar(255)", "NOT NULL"), 
            ("city", "varchar(100)", "NOT NULL"),
            ("state", "varchar(100)", ""), # State can be nullable (for international schools)
            ("country", "varchar(100)", "NOT NULL")
        ],
        "indexes": ["schoolID"]
    },
    "SeriesPost": {
        "columns": [
            # Core Primary Key Components
            ("yearID", "int", "NOT NULL"),
            ("round", "varchar(50)", "NOT NULL"), # Identifier for the series round (e.g., 'WS', 'LCS')
            
            # Team Information
            ("teamIDwinner", "varchar(3)", "NOT NULL"),
            ("lgIDwinner", "varchar(3)", ""),
            ("teamIDloser", "varchar(3)", "NOT NULL"),
            ("lgIDloser", "varchar(3)", ""),
            
            # Series Results
            ("wins", "int", ""),
            ("losses", "int", ""),
            ("ties", "int", "")
        ],
        "indexes": ["yearID", "round"]
    },
    "Teams": {
        "columns": [
            # Core Primary Key Components
            ("yearID", "int", "NOT NULL"),
            ("lgID", "varchar(3)", "NOT NULL"),
            ("teamID", "varchar(3)", "NOT NULL"),
            
            # Team Identifiers and Placeholders
            ("franchID", "varchar(3)", ""),
            ("divID", "varchar(1)", ""),
            
            # Standings/Record
            ("Rank", "int", ""),
            ("G", "int", ""),
            ("Ghome", "int", ""),
            ("W", "int", ""),
            ("L", "int", ""),
            ("DivWin", "varchar(1)", ""),
            ("WCWin", "varchar(1)", ""),
            ("LgWin", "varchar(1)", ""),
            ("WSWin", "varchar(1)", ""),
            
            # Batting Statistics (QUOTED 2B and 3B to avoid SQL parsing errors)
            ("R", "int", ""),
            ("AB", "int", ""),
            ("H", "int", ""),
            ('"2B"', "int", ""),        
            ('"3B"', "int", ""),        
            ("HR", "int", ""),
            ("BB", "int", ""),
            ("SO", "int", ""),
            ("SB", "int", ""),
            ("CS", "int", ""),
            ("HBP", "int", ""),
            ("SF", "int", ""),
            
            # Pitching/Defense Statistics
            ("RA", "int", ""),
            ("ER", "int", ""),
            ("ERA", "real", ""), # Using 'real' for floating point
            ("CG", "int", ""),
            ("SHO", "int", ""),
            ("SV", "int", ""),
            ("IPouts", "int", ""),
            ("HA", "int", ""),
            ("HRA", "int", ""),
            ("BBA", "int", ""),
            ("SOA", "int", ""),
            ("E", "int", ""),
            ("DP", "int", ""),
            ("FP", "real", ""), # Fielding Percentage (Using 'real' for floating point)
            
            # Descriptive/Reference Columns
            ("name", "varchar(100)", ""),
            ("park", "varchar(255)", ""),
            ("attendance", "bigint", ""), # Attendance can be a large number
            ("BPF", "int", ""),
            ("PPF", "int", ""),
            
            # IDs for other reference systems
            ("teamIDBR", "varchar(3)", ""),
            ("teamIDlahman45", "varchar(3)", ""),
            ("teamIDretro", "varchar(3)", "")
        ],
        "indexes": ["yearID", "lgID", "teamID"]
    },
    "TeamsFranchises": {
        "columns": [
            # Core Primary Key Component
            ("franchID", "varchar(3)", "NOT NULL"), # Unique franchise identifier (e.g., BOS)
            
            # Franchise Information
            ("franchName", "varchar(50)", "NOT NULL"), 
            
            # Status and Association
            ("active", "varchar(3)", ""), # 'Y' if franchise is currently active
            ("NAassoc", "varchar(3)", "")  # National Association Association
        ],
        "indexes": ["franchID"]
    },
    "TeamsHalf": {
        "columns": [
            # Core Primary Key Components
            ("yearID", "int", "NOT NULL"),
            ("lgID", "varchar(3)", "NOT NULL"), 
            ("teamID", "varchar(3)", "NOT NULL"),
            ("Half", "int", "NOT NULL"),     # 1 for first half, 2 for second half
            
            # Standings/Record
            ("divID", "varchar(1)", ""),
            ("DivWin", "varchar(1)", ""),
            ("Rank", "int", ""),
            ("G", "int", ""),
            ("W", "int", ""),
            ("L", "int", "")
        ],
        "indexes": ["yearID", "lgID", "teamID", "Half"]
    }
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