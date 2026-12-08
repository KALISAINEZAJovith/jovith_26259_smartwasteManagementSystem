-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_indexes.sql
-- Phase   : IV
-- ============================================================

-- Allow this script to be rerun safely without touching other indexes.
BEGIN
    FOR index_rec IN (
        SELECT index_name
        FROM user_indexes
        WHERE index_name IN (
            'IDX_SUBREGION_REGION',
            'IDX_COUNTRY_SUBREGION',
            'IDX_COUNTRYYEAR_COUNTRY',
            'IDX_WASTE_COUNTRY',
            'IDX_WASTE_SOURCE',
            'IDX_RECYCLING_COUNTRY',
            'IDX_RECYCLING_SOURCE',
            'IDX_COUNTRYYEAR_YEAR',
            'IDX_WASTE_YEAR_VALUE',
            'IDX_RECYCLING_YEAR_PCT',
            'IDX_COUNTRY_NAME_UPPER'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'DROP INDEX ' || index_rec.index_name;
    END LOOP;
END;
/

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

-- Function-based index. The ISO3 unique constraint already provides its index.
CREATE INDEX idx_country_name_upper
    ON country(UPPER(country_name)) TABLESPACE smartwaste_idx;
