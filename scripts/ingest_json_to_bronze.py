"""
Step 2: Ingest Team A booking status event JSON/NDJSON files into Bronze.

This script reads booking_status_events.ndjson if available, otherwise
booking_status_events.json, and writes a raw Bronze CSV copy with ingestion metadata.

Required .env variables:
    SOURCE_JSON_PATH
    BRONZE_PATH
"""

from __future__ import annotations

import json
import os
from datetime import datetime, timezone
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv


def get_paths() -> tuple[Path, Path]:
    load_dotenv()
    source_json_path = Path(os.getenv("SOURCE_JSON_PATH", "data/source_json"))
    bronze_path = Path(os.getenv("BRONZE_PATH", "data/bronze"))
    return source_json_path, bronze_path


def read_status_events(source_json_path: Path) -> pd.DataFrame:
    ndjson_file = source_json_path / "booking_status_events.ndjson"
    json_file = source_json_path / "booking_status_events.json"

    if ndjson_file.exists():
        return pd.read_json(ndjson_file, lines=True)

    if json_file.exists():
        with open(json_file, "r", encoding="utf-8") as f:
            data = json.load(f)
        return pd.DataFrame(data)

    raise FileNotFoundError(
        f"Could not find {ndjson_file} or {json_file}. "
        "Check SOURCE_JSON_PATH in your .env file."
    )


def add_ingestion_metadata(df: pd.DataFrame) -> pd.DataFrame:
    ingestion_time = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S")
    df = df.copy()
    df["_source_system"] = "json_event_source_team_a"
    df["_source_table"] = "booking_status_events"
    df["_ingested_at_utc"] = ingestion_time
    return df


def write_bronze_events(df: pd.DataFrame, bronze_path: Path) -> Path:
    run_date = datetime.now(timezone.utc).strftime("%Y%m%d")
    output_dir = bronze_path / "team_a_booking_status_events" / f"ingestion_date={run_date}"
    output_dir.mkdir(parents=True, exist_ok=True)

    output_file = output_dir / "booking_status_events_bronze.csv"
    df.to_csv(output_file, index=False)
    return output_file


def main() -> None:
    print("Starting Team A JSON event to Bronze ingestion...")

    source_json_path, bronze_path = get_paths()
    bronze_path.mkdir(parents=True, exist_ok=True)

    df = read_status_events(source_json_path)
    bronze_df = add_ingestion_metadata(df)
    output_file = write_bronze_events(bronze_df, bronze_path)

    print(f"Loaded {len(bronze_df):>5} booking status event rows to {output_file}")
    print("JSON event Bronze ingestion completed successfully.")


if __name__ == "__main__":
    main()
