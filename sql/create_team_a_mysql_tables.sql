-- Ford Team A: Customer & Vehicle Service Booking System - MySQL DDL
-- Run this in MySQL Workbench or MySQL CLI.

CREATE DATABASE IF NOT EXISTS ford_team_a;
USE ford_team_a;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS vehicles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS service_centers;
DROP TABLE IF EXISTS service_types;
DROP TABLE IF EXISTS booking_channels;
DROP TABLE IF EXISTS regions;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE regions (
    region_id VARCHAR(10) PRIMARY KEY,
    region_name VARCHAR(100),
    country VARCHAR(50),
    city VARCHAR(100),
    timezone VARCHAR(50)
) ENGINE=InnoDB;

CREATE TABLE booking_channels (
    channel_id VARCHAR(10) PRIMARY KEY,
    channel_name VARCHAR(100),
    channel_group VARCHAR(50),
    is_digital CHAR(1)
) ENGINE=InnoDB;

CREATE TABLE service_types (
    service_type_id VARCHAR(10) PRIMARY KEY,
    service_type_name VARCHAR(100),
    standard_duration_mins INT,
    base_price DECIMAL(10,2),
    requires_parts CHAR(1)
) ENGINE=InnoDB;

CREATE TABLE service_centers (
    service_center_id VARCHAR(10) PRIMARY KEY,
    service_center_name VARCHAR(150),
    region_id VARCHAR(10),
    city VARCHAR(100),
    capacity_per_day INT,
    opening_time TIME,
    closing_time TIME,
    active_flag CHAR(1),
    CONSTRAINT fk_service_centers_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
) ENGINE=InnoDB;

CREATE TABLE customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(30),
    address_city VARCHAR(100),
    region_id VARCHAR(10),
    customer_segment VARCHAR(50),
    created_at DATETIME,
    updated_at DATETIME,
    CONSTRAINT fk_customers_region FOREIGN KEY (region_id) REFERENCES regions(region_id)
) ENGINE=InnoDB;

CREATE TABLE vehicles (
    vehicle_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    registration_number VARCHAR(30),
    vin VARCHAR(30),
    vehicle_model VARCHAR(100),
    vehicle_year INT,
    fuel_type VARCHAR(50),
    warranty_status VARCHAR(50),
    purchase_date DATE,
    created_at DATETIME,
    CONSTRAINT fk_vehicles_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
) ENGINE=InnoDB;

CREATE TABLE bookings (
    booking_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    vehicle_id VARCHAR(20),
    service_center_id VARCHAR(20),
    service_type_id VARCHAR(20),
    channel_id VARCHAR(20),
    preferred_service_date DATE,
    preferred_time_slot VARCHAR(30),
    booking_status VARCHAR(50),
    booking_created_at DATETIME,
    booking_updated_at DATETIME,
    estimated_price DECIMAL(10,2),
    customer_notes TEXT,
    CONSTRAINT fk_bookings_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_bookings_vehicle FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id),
    CONSTRAINT fk_bookings_service_center FOREIGN KEY (service_center_id) REFERENCES service_centers(service_center_id),
    CONSTRAINT fk_bookings_service_type FOREIGN KEY (service_type_id) REFERENCES service_types(service_type_id),
    CONSTRAINT fk_bookings_channel FOREIGN KEY (channel_id) REFERENCES booking_channels(channel_id)
) ENGINE=InnoDB;
