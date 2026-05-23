# Step 1 MySQL Files

Copy these files into your project:

- `sql/create_team_a_mysql_tables.sql`
- `sql/load_team_a_csv_to_mysql.sql`
- `sql/validate_team_a_mysql_counts.sql`
- `scripts/load_csv_to_mysql.py`

Recommended loading method: use the Python loader after creating the MySQL tables.

Expected row counts:

| Table | Rows |
|---|---:|
| regions | 10 |
| booking_channels | 4 |
| service_types | 10 |
| service_centers | 20 |
| customers | 100 |
| vehicles | 132 |
| bookings | 500 |
