# Step 2: Bronze Ingestion

## Goal

Extract Team A source data from MySQL and JSON event files, then land it into the Bronze layer.

## Scripts

```text
scripts/ingest_mysql_to_bronze.py
scripts/ingest_json_to_bronze.py
scripts/validate_bronze_counts.py
```

## Commands

From the project root:

```bash
python scripts/ingest_mysql_to_bronze.py
python scripts/ingest_json_to_bronze.py
python scripts/validate_bronze_counts.py
```

## Expected Bronze Output

```text
data/bronze/team_a_regions/ingestion_date=YYYYMMDD/regions_bronze.csv
data/bronze/team_a_booking_channels/ingestion_date=YYYYMMDD/booking_channels_bronze.csv
data/bronze/team_a_service_types/ingestion_date=YYYYMMDD/service_types_bronze.csv
data/bronze/team_a_service_centers/ingestion_date=YYYYMMDD/service_centers_bronze.csv
data/bronze/team_a_customers/ingestion_date=YYYYMMDD/customers_bronze.csv
data/bronze/team_a_vehicles/ingestion_date=YYYYMMDD/vehicles_bronze.csv
data/bronze/team_a_bookings/ingestion_date=YYYYMMDD/bookings_bronze.csv
data/bronze/team_a_booking_status_events/ingestion_date=YYYYMMDD/booking_status_events_bronze.csv
```

## Bronze Metadata Columns

Every Bronze file gets these audit columns:

```text
_source_system
_source_table
_ingested_at_utc
```
