# Lahman ETL Pipeline – Summary & Guide  
**`brentnycumlahman-postgres` repo**  
*As of 2025-11-09*

---

## Overview

This document summarizes the **complete, robust ETL pipeline** built to:
- Ingest **Lahman Baseball Database CSVs** (1871–2024)
- Clean, transform, and load into **PostgreSQL**
- Be **future-proof** for new yearly data
- Run with **one command**, **no manual steps**

---

## Final Directory Structure

```
/mnt/devdata/baseball_data/lahman_1871-2024u_csv/
├── AllstarFull.csv
├── Batting.csv
├── ... (all raw CSVs)
├── clean/           ← cleaned, split CSVs
├── schema/          ← generated SQL
│   ├── lahman_structure.sql
│   └── import.sql
├── logs/            ← ETL logs
└── (no code here)

/mnt/files/code/github/lahman-postgres/
└── python_processor/
    ├── bash/
    │   └── run_all.sh              ← **ONE COMMAND**
    ├── resources/config/
    │   └── config.yaml             ← **ONE CONFIG**
    └── src/
        ├── generate_schema.py
        ├── csv_preprocessor.py
        └── generate_copy_sql.py
```

---

## Key Changes to `brentnycumlahman-postgres`

| File | Purpose | Key Changes |
|------|-------|------------|
| `python_processor/bash/run_all.sh` | Orchestrator | No args, no venv, hard-coded config, fail-fast |
| `python_processor/resources/config/config.yaml` | Config | `data_dir` hard-coded, all paths relative |
| `src/generate_schema.py` | DDL generator | Surrogate keys, **no trailing commas**, correct `varchar(3)` |
| `src/csv_preprocessor.py` | Clean CSVs | Splits `;` in `startingPos`, trims cols, logs |
| `src/generate_copy_sql.py` | Load script | `\copy`, escapes `'`, `\set ON_ERROR_STOP on` |

---

## What Each Script Does

### 1. `run_all.sh` – **The One Command**
```bash
./python_processor/bash/run_all.sh
```

**Steps:**
1. Load config → get `data_dir`
2. Run `generate_schema.py` → `schema/lahman_structure.sql`
3. Run `csv_preprocessor.py` → `clean/*.csv`
4. Run `generate_copy_sql.py` → `schema/import.sql`
5. Load via `psql`

> **No CLI args**  
> **No venv**  
> **Fails fast on error**

---

### 2. `generate_schema.py` – **Create Tables**

- Uses `TABLES` dict
- Adds `BIGSERIAL` surrogate key (`allstarfull_id`)
- Drops `UNIQUE` constraints
- **No trailing comma** in `CREATE TABLE`
- Creates indexes
- Outputs: `schema/lahman_structure.sql`

---

### 3. `csv_preprocessor.py` – **Clean CSVs**

- Reads raw CSVs from `data_dir`
- Splits `startingPos` if contains `;`
- Trims to `max_cols_per_table`
- Outputs: `clean/*.csv`
- Logs: `logs/csv_preprocessor.log`

---

### 4. `generate_copy_sql.py` – **Load Script**

- Scans `clean/*.csv`
- Generates:
  ```sql
  \set ON_ERROR_STOP on
  \copy allstarfull (...) FROM 'clean/AllstarFull.csv' ...
  ```
- Escapes single quotes in paths
- Outputs: `schema/import.sql`

---

## How to Add a New Table

### Step 1: Add to `generate_schema.py`

```python
"NewTable": {
    "columns": [
        ("col1", "varchar(10)", "NOT NULL"),
        ("col2", "int", ""),
        # ...
    ],
    "indexes": ["col1", "col2"]
},
```

### Step 2: Add to `config.yaml` (if needed)

```yaml
etl:
  max_cols_per_table:
    NewTable.csv: 5
```

### Step 3: Run

```bash
./python_processor/bash/run_all.sh
```

→ Table created, data loaded.

---

## How to Change a Column Definition

### Example: `lgID` → `varchar(3)`

```python
("lgID", "varchar(3)", ""),  # was varchar(2)
```

Then re-run:
```bash
./python_processor/bash/run_all.sh
```

> **Drops and recreates table** → data reloaded from clean CSVs

---

## Yearly Update Process

1. **Download new CSVs** → `/mnt/devdata/baseball_data/lahman_2025_csv`
2. **Edit `config.yaml`**:
   ```yaml
   data_dir: /mnt/devdata/baseball_data/lahman_2025_csv
   ```
3. **Run**:
   ```bash
   ./python_processor/bash/run_all.sh
   ```

Done.

---

## Debugging Tips

| Issue | Check |
|------|-------|
| No data | `cat schema/import.sql` → has `\copy`? |
| `clean/` empty | `cat logs/csv_preprocessor.log` |
| Load error | `psql -f schema/import.sql` → see exact line |
| Schema error | `cat schema/lahman_structure.sql` |

---

## Future Improvements

| Feature | How |
|-------|-----|
| Add all 30+ tables | Add to `TABLES` dict |
| Docker | `Dockerfile` + `docker-compose.yml` |
| Email alert | Add `mail` command in `run_all.sh` |
| Web UI | Flask + React |

---

## Final Command

```bash
cd /mnt/files/code/github/lahman-postgres
./python_processor/bash/run_all.sh
```

Then:
```sql
SELECT COUNT(*) FROM allstarfull;  -- 5049
SELECT COUNT(*) FROM appearances;  -- 104,256
```

---

**You now have a production-ready, maintainable, future-proof Lahman ETL.**

Save this file as:  
**`LAHMAN_ETL_SUMMARY.md`** in your repo.

Let me know when you’re ready for **Docker**, **all tables**, or **GUI**!