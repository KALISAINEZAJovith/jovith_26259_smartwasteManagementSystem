-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_create_tables.sql
-- Phase   : IV
-- ============================================================

-- Connect directly to c_26259_jovith_smartwaste_db before running this script.

CREATE TABLE region (
    region_id NUMBER(10),
    region_name VARCHAR2(100)
) TABLESPACE smartwaste_data;

CREATE TABLE subregion (
    subregion_id NUMBER(10),
    region_id NUMBER(10),
    subregion_name VARCHAR2(150)
) TABLESPACE smartwaste_data;

CREATE TABLE country (
    country_id NUMBER(10),
    subregion_id NUMBER(10),
    iso3 VARCHAR2(3),
    country_name VARCHAR2(150)
) TABLESPACE smartwaste_data;

CREATE TABLE data_source (
    source_id NUMBER(10),
    source_code VARCHAR2(3),
    source_name VARCHAR2(100)
) TABLESPACE smartwaste_data;

CREATE TABLE country_year (
    country_id NUMBER(10),
    observation_year NUMBER(4),
    population_1000 NUMBER(18,3),
    growth_rate_pct NUMBER(8,6),
    pop_density_per_km2 NUMBER(12,3)
) TABLESPACE smartwaste_data;

CREATE TABLE waste_collection (
    country_id NUMBER(10),
    observation_year NUMBER(4),
    source_id NUMBER(10),
    waste_collected_1000t NUMBER(18,4)
) TABLESPACE smartwaste_data;

CREATE TABLE recycling_record (
    country_id NUMBER(10),
    observation_year NUMBER(4),
    source_id NUMBER(10),
    recycled_pct NUMBER(8,6)
) TABLESPACE smartwaste_data;
