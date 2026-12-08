-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_staging_load.sql
-- Phase   : IV
-- ============================================================

-- Connect directly to c_26259_jovith_smartwaste_db before running this script.

-- All staging columns are VARCHAR2 so SQL Developer Import Data
-- and SQL*Loader do not reject raw text or blank values.
CREATE TABLE stg_panel_country_year (
    country_id VARCHAR2(50),
    iso3 VARCHAR2(50),
    country_name VARCHAR2(150),
    subregion_name VARCHAR2(150),
    region_name VARCHAR2(100),
    observation_year VARCHAR2(50),
    source_collected VARCHAR2(50),
    source_recycled VARCHAR2(50),
    waste_collected VARCHAR2(100),
    recycled_pct VARCHAR2(100),
    population_1000 VARCHAR2(100),
    growth_rate_pct VARCHAR2(100),
    pop_density VARCHAR2(100),
    waste_kg_per_capita VARCHAR2(100)
) TABLESPACE smartwaste_data;
