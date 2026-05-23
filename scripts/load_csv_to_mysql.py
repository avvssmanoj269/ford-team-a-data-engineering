from pathlib import Path
import os
import pandas as pd
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()

MYSQL_HOST = os.getenv("MYSQL_HOST", "localhost")
MYSQL_PORT = os.getenv("MYSQL_PORT", "3306")
MYSQL_DB = os.getenv("MYSQL_DB", "ford_team_a")
MYSQL_USER = os.getenv("MYSQL_USER", "root")
MYSQL_PASSWORD = os.getenv("MYSQL_PASSWORD", "manoj269")
SOURCE_CSV_PATH = Path(os.getenv("SOURCE_CSV_PATH", "data/source_csv"))

engine = create_engine(
    f"mysql+pymysql://{MYSQL_USER}:{MYSQL_PASSWORD}@{MYSQL_HOST}:{MYSQL_PORT}/{MYSQL_DB}"
)

load_order = [
    ("regions", "regions.csv"),
    ("booking_channels", "booking_channels.csv"),
    ("service_types", "service_types.csv"),
    ("service_centers", "service_centers.csv"),
    ("customers", "customers.csv"),
    ("vehicles", "vehicles.csv"),
    ("bookings", "bookings.csv"),
]

with engine.begin() as conn:
    conn.execute(text("SET FOREIGN_KEY_CHECKS = 0"))
    for table_name, _ in reversed(load_order):
        conn.execute(text(f"TRUNCATE TABLE {table_name}"))
    conn.execute(text("SET FOREIGN_KEY_CHECKS = 1"))

for table_name, file_name in load_order:
    file_path = SOURCE_CSV_PATH / file_name
    df = pd.read_csv(file_path)
    df.to_sql(table_name, engine, if_exists="append", index=False, chunksize=1000)
    print(f"Loaded {len(df):>5} rows into {table_name}")

with engine.connect() as conn:
    print("\nValidation counts:")
    for table_name, _ in load_order:
        count = conn.execute(text(f"SELECT COUNT(*) FROM {table_name}")).scalar()
        print(f"{table_name:<20} {count}")
