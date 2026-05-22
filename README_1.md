# Ford Team A Data Engineering Project

## Project Overview

This project simulates the Team A customer and vehicle service booking system for Ford Motors.

The project builds an end-to-end data engineering pipeline that ingests booking, customer, vehicle, service center, service type, region, and booking status event data from multiple source formats into a data lake and data warehouse for analytics and reporting.

## Team A Scope

Team A handles:

- Online service bookings
- Walk-in service bookings
- Customer details
- Vehicle details
- Service type
- Preferred service date
- Booking channel
- Region
- Service center
- Initial booking status

## Tech Stack

- MySQL
- Python
- Apache Airflow
- PySpark
- Data Lake Bronze/Silver/Gold architecture
- dbt
- Great Expectations
- Power BI
- GitHub Actions CI/CD

## Data Pipeline Flow

Source Systems  
→ Ingestion  
→ Bronze Layer  
→ PySpark Transformation  
→ Silver Layer  
→ Gold Layer  
→ Warehouse  
→ dbt Models  
→ Power BI Reports

## Source Datasets

- customers.csv
- vehicles.csv
- bookings.csv
- service_centers.csv
- service_types.csv
- booking_channels.csv
- regions.csv
- booking_status_events.json

## Project Steps

1. Project setup and GitHub structure
2. Load source data into PostgreSQL
3. Build ingestion scripts
4. Land raw data into Bronze layer
5. Transform Bronze to Silver using PySpark
6. Create Gold datasets
7. Load Gold data into warehouse
8. Build dbt models
9. Add data quality checks
10. Orchestrate with Airflow
11. Add CI/CD using GitHub Actions
12. Build Power BI dashboards