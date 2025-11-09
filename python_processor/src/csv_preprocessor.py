#!/usr/bin/env python3
import argparse
import csv
import logging
import sys
from pathlib import Path
from typing import List, Iterable
import yaml
import os


def setup_logging(log_file: Path) -> logging.Logger:
    logger = logging.getLogger("preprocess")
    logger.setLevel(logging.INFO)
    fmt = logging.Formatter("%(asctime)s | %(levelname)-8s | %(message)s")
    ch = logging.StreamHandler(sys.stdout)
    ch.setFormatter(fmt)
    logger.addHandler(ch)
    log_file.parent.mkdir(parents=True, exist_ok=True)
    fh = logging.FileHandler(log_file)
    fh.setFormatter(fmt)
    logger.addHandler(fh)
    return logger

def load_config(cfg_path: Path) -> dict:
    return yaml.safe_load(cfg_path.read_text())

def split_row(row: List[str], idx: int) -> Iterable[List[str]]:
    if idx >= len(row): yield row[:]; return
    val = row[idx].strip()
    if not val or ';' not in val: yield row[:]; return
    parts = [p.strip() for p in val.split(';') if p.strip()]
    base = row[:idx] + [''] * (len(row) - idx - 1)
    for p in parts:
        yield base[:idx] + [p] + base[idx + 1:]

def process_file(src: Path, dst: Path, max_cols: int, split_col: str, logger):
    logger.info("Processing %s", src.name)
    with src.open("r", newline="", encoding="utf-8") as infile, \
         dst.open("w", newline="", encoding="utf-8") as outfile:
        reader = csv.reader(infile)
        writer = csv.writer(outfile)
        header = next(reader)
        split_idx = -1
        if split_col.lower() in (h.lower() for h in header):
            split_idx = next(i for i, h in enumerate(header) if h.lower() == split_col.lower())
        writer.writerow(header[:max_cols])
        in_c = out_c = 0
        for row in reader:
            in_c += 1
            row = row[:max_cols]
            if split_idx != -1 and split_idx < len(row):
                for r in split_row(row, split_idx):
                    writer.writerow(r)
                    out_c += 1
            else:
                writer.writerow(row)
                out_c += 1
        logger.info("%s: %d → %d rows", src.name, in_c, out_c)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--config", type=Path, default=Path(__file__).parents[2] / "config.yaml")
    args = parser.parse_args()

    cfg = load_config(args.config)
    p = cfg["paths"]
    etl = cfg["etl"]

    raw_dir = Path(p["raw_csv_dir"]).expanduser().resolve()
    clean_dir = Path(p["clean_csv_dir"]).expanduser().resolve()
    log_dir = Path(p["log_dir"]).expanduser().resolve()

    clean_dir.mkdir(parents=True, exist_ok=True)
    logger = setup_logging(log_dir / "csv_preprocessor.log")

    logger.info("=== CSV Preprocess START ===")
    logger.info("Raw: %s", raw_dir)
    logger.info("Clean: %s", clean_dir)

    csv_files = sorted(raw_dir.glob("*.csv"))
    max_cols_map = etl.get("max_cols_per_table", {})

    for src in csv_files:
        max_cols = max_cols_map.get(src.name)
        if max_cols is None:
            with src.open() as f:
                max_cols = len(next(csv.reader(f)))
        dst = clean_dir / src.name
        process_file(src, dst, max_cols, etl["split_column"], logger)

    logger.info("=== CSV Preprocess DONE ===")



def main():
    # ...
    data_dir = Path(os.getenv("LAHMAN_DATA_DIR", ".")).expanduser().resolve()
    cfg = load_config(Path(os.getenv("LAHMAN_CONFIG")))
    p = cfg["paths"]

    raw_dir = data_dir / p.get("raw_csv_dir", ".")
    clean_dir = data_dir / p.get("clean_csv_dir", "./clean")
    # ...