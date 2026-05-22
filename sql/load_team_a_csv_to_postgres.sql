-- Run from psql after updating the absolute path to your local folder.
-- Example: \copy team_a_source.regions FROM '/path/ford_team_a_project/data/source_csv/regions.csv' CSV HEADER;

\copy team_a_source.regions FROM 'data/source_csv/regions.csv' CSV HEADER;
\copy team_a_source.booking_channels FROM 'data/source_csv/booking_channels.csv' CSV HEADER;
\copy team_a_source.service_types FROM 'data/source_csv/service_types.csv' CSV HEADER;
\copy team_a_source.service_centers FROM 'data/source_csv/service_centers.csv' CSV HEADER;
\copy team_a_source.customers FROM 'data/source_csv/customers.csv' CSV HEADER;
\copy team_a_source.vehicles FROM 'data/source_csv/vehicles.csv' CSV HEADER;
\copy team_a_source.bookings FROM 'data/source_csv/bookings.csv' CSV HEADER;
