-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_indexes.sql
-- Phase   : IV
-- ============================================================

-- Foreign-key indexes
CREATE INDEX idx_subregion_region
    ON subregion(region_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_country_subregion
    ON country(subregion_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_countryyear_country
    ON country_year(country_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_waste_country
    ON waste_collection(country_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_waste_source
    ON waste_collection(source_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_recycling_country
    ON recycling_record(country_id) TABLESPACE smartwaste_idx;
CREATE INDEX idx_recycling_source
    ON recycling_record(source_id) TABLESPACE smartwaste_idx;

-- Frequently searched and reporting columns
CREATE INDEX idx_countryyear_year
    ON country_year(observation_year) TABLESPACE smartwaste_idx;
CREATE INDEX idx_waste_year_value
    ON waste_collection(observation_year, waste_collected_1000t)
    TABLESPACE smartwaste_idx;
CREATE INDEX idx_recycling_year_pct
    ON recycling_record(observation_year, recycled_pct)
    TABLESPACE smartwaste_idx;

-- Unique and function-based indexes
CREATE UNIQUE INDEX idx_country_iso3_unique
    ON country(iso3) TABLESPACE smartwaste_idx;
CREATE INDEX idx_country_name_upper
    ON country(UPPER(country_name)) TABLESPACE smartwaste_idx;
