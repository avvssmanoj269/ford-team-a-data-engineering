-- Ford Team A: MySQL LOAD DATA script
-- Update the file paths before running this script.
-- On Windows, use forward slashes in file paths, for example:
-- C:/Users/MANOJ/ford-data-engineering/data/source_csv/regions.csv

USE ford_team_a;

-- This may be required in the MySQL client connection:
-- mysql --local-infile=1 -u root -p

SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/regions.csv'
INTO TABLE regions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/booking_channels.csv'
INTO TABLE booking_channels
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/service_types.csv'
INTO TABLE service_types
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/service_centers.csv'
INTO TABLE service_centers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/vehicles.csv'
INTO TABLE vehicles
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'C:/Users/MANOJ/ford-data-engineering/data/source_csv/bookings.csv'
INTO TABLE bookings
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
