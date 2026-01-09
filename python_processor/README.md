# Lahman Baseball Database ETL Pipeline

This project automates the extraction, transformation, and loading (ETL) of the **Lahman Baseball Database** (1871-2025) into a PostgreSQL instance. It handles data cleaning, schema generation, and high-speed data ingestion.



## 🚀 Overview of the Pipeline

The pipeline is managed by a master shell script (`run_all.sh`) that executes four distinct stages:

1.  **Schema Generation (`generate_schema.py`)**: 
    * Defines the database structure using a Python dictionary.
    * Adds `BIGSERIAL` surrogate primary keys to every table for better indexing and joining.
    * Produces `lahman_structure.sql`.

2.  **CSV Preprocessing (`csv_preprocessor.py`)**:
    * Cleans raw CSV files (e.g., handling semicolon-delimited values).
    * Trims or maps columns to match the target schema.
    * Outputs cleaned files to the `/clean` directory.

3.  **Import Script Generation (`generate_copy_sql.py`)**:
    * Maps the cleaned CSV files to the generated SQL schema.
    * Produces `import.sql` containing optimized PostgreSQL `\copy` commands.

4.  **Database Loading**:
    * Connects to PostgreSQL and executes the SQL scripts in a single transaction.
    * Uses standardized connection parameters to ensure compatibility with local PostgreSQL environments.

---

## 🛠 Recent Fixes & Version Compatibility (2025 Update)

During the implementation of the 1871-2025 data release, the following specific issues were resolved:

* **Batting Table Alignment**: Updated the schema to 22 columns to match the removal of legacy fields `G_batting` and `G_old` in the latest data release.
* **Environment Injection**: The script now uses `export LAHMAN_CONFIG` to ensure all Python sub-processes share the same configuration path.
* **Case Sensitivity**: Resolved file-loading errors by ensuring filename case-consistency (e.g., `FieldingOFsplit.csv`).
* **Authentication**: Improved the connection logic to default to `localhost` to bypass "Peer Authentication" failures on Linux.

---

## 📋 Prerequisites

* **Python 3.x** with `PyYAML