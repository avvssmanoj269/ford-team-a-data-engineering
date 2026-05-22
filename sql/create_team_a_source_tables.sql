-- Ford Team A: Customer & Vehicle Service Booking System - PostgreSQL DDL

CREATE SCHEMA IF NOT EXISTS team_a_source;

DROP TABLE IF EXISTS team_a_source.bookings;
DROP TABLE IF EXISTS team_a_source.vehicles;
DROP TABLE IF EXISTS team_a_source.customers;
DROP TABLE IF EXISTS team_a_source.service_centers;
DROP TABLE IF EXISTS team_a_source.service_types;
DROP TABLE IF EXISTS team_a_source.booking_channels;
DROP TABLE IF EXISTS team_a_source.regions;

CREATE TABLE team_a_source.regions (
    region_id VARCHAR(10) PRIMARY KEY,
    region_name VARCHAR(100),
    country VARCHAR(50),
    city VARCHAR(100),
    timezone VARCHAR(50)
);

CREATE TABLE team_a_source.booking_channels (
    channel_id VARCHAR(10) PRIMARY KEY,
    channel_name VARCHAR(100),
    channel_group VARCHAR(50),
    is_digital CHAR(1)
);

CREATE TABLE team_a_source.service_types (
    service_type_id VARCHAR(10) PRIMARY KEY,
    service_type_name VARCHAR(100),
    standard_duration_mins INT,
    base_price NUMERIC(10,2),
    requires_parts CHAR(1)
);

CREATE TABLE team_a_source.service_centers (
    service_center_id VARCHAR(10) PRIMARY KEY,
    service_center_name VARCHAR(150),
    region_id VARCHAR(10),
    city VARCHAR(100),
    capacity_per_day INT,
    opening_time TIME,
    closing_time TIME,
    active_flag CHAR(1)
);

CREATE TABLE team_a_source.customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(150),
    phone VARCHAR(30),
    address_city VARCHAR(100),
    region_id VARCHAR(10),
    customer_segment VARCHAR(50),
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE team_a_source.vehicles (
    vehicle_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    registration_number VARCHAR(30),
    vin VARCHAR(30),
    vehicle_model VARCHAR(100),
    vehicle_year INT,
    fuel_type VARCHAR(50),
    warranty_status VARCHAR(50),
    purchase_date DATE,
    created_at TIMESTAMP
);

CREATE TABLE team_a_source.bookings (
    booking_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    vehicle_id VARCHAR(20),
    service_center_id VARCHAR(20),
    service_type_id VARCHAR(20),
    channel_id VARCHAR(20),
    preferred_service_date DATE,
    preferred_time_slot VARCHAR(30),
    booking_status VARCHAR(50),
    booking_created_at TIMESTAMP,
    booking_updated_at TIMESTAMP,
    estimated_price NUMERIC(10,2),
    customer_notes TEXT
);
