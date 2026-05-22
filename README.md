<<<<<<< HEAD
# Ford Team A Dataset Pack

Team A represents the Customer & Vehicle Service Booking System.

## Files Included

### CSV source files
- data/source_csv/customers.csv: 100 records
- data/source_csv/vehicles.csv: 132 records
- data/source_csv/bookings.csv: 500 records
- data/source_csv/service_centers.csv: 20 records
- data/source_csv/service_types.csv: 10 records
- data/source_csv/booking_channels.csv: 4 records
- data/source_csv/regions.csv: 10 records

### JSON event files
- data/source_json/booking_status_events.json: 1055 event records
- data/source_json/booking_status_events.ndjson: same records in newline-delimited format for streaming/micro-batch practice

### SQL scripts
- sql/create_team_a_source_tables.sql
- sql/load_team_a_csv_to_postgres.sql

## Recommended Hands-on Stack
- PostgreSQL: simulate Team A operational source database
- Python: ingestion scripts
- Airflow: orchestration
- Data Lake folders: bronze/silver/gold zones
- PySpark: transformation and cleaning
- Snowflake or PostgreSQL: warehouse
- dbt: warehouse modeling
- Great Expectations/dbt tests: data quality
- Power BI: dashboard

## First Step
Load the reference and transaction CSV files into PostgreSQL. Keep the JSON file outside PostgreSQL initially to simulate event/API data.
=======
# ford-team-a-data-engineering
>>>>>>> ae0d61c12f6e3437e87944fc1518be3e2ef79acd
