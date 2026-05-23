"""
Step 2: Ingest Team A MySQL source tables into the Bronze data lake layer.

This script extracts source tables from MySQL and writes raw copies as CSV files
into data/bronze/<table_name>/ with ingestion metadata.

Required .env variables:
    MYSQL_HOST
    MYSQL_PORT
    MYSQL_DB
    MYSQL_USER
    MYSQL_PASSWORD
    BRONZE_PATH
"""

from __future__ import annotations

import os
from datetime import datetime, timezone
from pathlib import Path

import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text


TABLES_TO_INGEST = [
    "regions",
    "booking_channels",
    "service_types",
    "service_centers",
    "customers",
    "vehicles",
    "bookings",
]


def get_mysql_engine():
    load_dotenv()

    host = os.getenv("MYSQL_HOST", "localhost")
    port = os.getenv("MYSQL_PORT", "3306")
    database = os.getenv("MYSQL_DB", "ford_team_a")
    user = os.getenv("MYSQL_USER", "root")
    password = os.getenv("MYSQL_PASSWORD")

    if not password:
        raise ValueError("MYSQL_PASSWORD is missing. Please set it in your .env file.")

    connection_url = f"mysql+pymysql://{user}:{password}@{host}:{port}/{database}"
    return create_engine(connection_url)


def get_bronze_base_path() -> Path:
    load_dotenv()
    bronze_path = os.getenv("BRONZE_PATH", "data/bronze")
    return Path(bronze_path)


def extract_table(engine, table_name: str) -> pd.DataFrame:
    query = f"SELECT * FROM {table_name}"
    return pd.read_sql(query, engine)


def add_ingestion_metadata(df: pd.DataFrame, source_table: str) -> pd.DataFrame:
    ingestion_time = datetime.now(timezone.utc).strftime("%Y-%m-%d %H:%M:%S")
    df = df.copy()
    df["_source_system"] = "mysql_team_a"
    df["_source_table"] = source_table
    df["_ingested_at_utc"] = ingestion_time
    return df


def write_bronze_csv(df: pd.DataFrame, bronze_base_path: Path, table_name: str) -> Path:
    run_date = datetime.now(timezone.utc).strftime("%Y%m%d")
    output_dir = bronze_base_path / f"team_a_{table_name}" / f"ingestion_date={run_date}"
    output_dir.mkdir(parents=True, exist_ok=True)

    output_file = output_dir / f"{table_name}_bronze.csv"
    df.to_csv(output_file, index=False)
    return output_file


def validate_source_table_exists(engine, table_name: str) -> bool:
    query = text(
        """
        SELECT COUNT(*) AS table_count
        FROM information_schema.tables
        WHERE table_schema = DATABASE()
          AND table_name = :table_name
        """
    )
    with engine.connect() as conn:
        result = conn.execute(query, {"table_name": table_name}).scalar()
    return result == 1


def main() -> None:
    print("Starting Team A MySQL to Bronze ingestion...")

    engine = get_mysql_engine()
    bronze_base_path = get_bronze_base_path()
    bronze_base_path.mkdir(parents=True, exist_ok=True)

    summary = []

    for table_name in TABLES_TO_INGEST:
        if not validate_source_table_exists(engine, table_name):
            raise RuntimeError(f"Source table does not exist in MySQL: {table_name}")

        df = extract_table(engine, table_name)
        bronze_df = add_ingestion_metadata(df, table_name)
        output_file = write_bronze_csv(bronze_df, bronze_base_path, table_name)

        summary.append((table_name, len(bronze_df), output_file))
        print(f"Loaded {len(bronze_df):>5} rows from {table_name:<20} to {output_file}")

    print("\nBronze ingestion completed successfully.")
    print("\nIngestion summary:")
    for table_name, row_count, output_file in summary:
        print(f"{table_name:<20} {row_count:>5} rows  ->  {output_file}")


if __name__ == "__main__":
    main()
