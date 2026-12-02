-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 10_validation.sql
-- Phase   : IV
-- ============================================================

SELECT 'STAGING' AS data_set, COUNT(*) AS row_count
FROM stg_panel_country_year
UNION ALL
SELECT 'COUNTRY_YEAR', COUNT(*) FROM country_year
UNION ALL
SELECT 'WASTE_COLLECTION', COUNT(*) FROM waste_collection
UNION ALL
SELECT 'RECYCLING_RECORD', COUNT(*) FROM recycling_record
UNION ALL
SELECT 'COUNTRY', COUNT(*) FROM country
UNION ALL
SELECT 'SUBREGION', COUNT(*) FROM subregion
UNION ALL
SELECT 'REGION', COUNT(*) FROM region;

SELECT COUNT(*) AS orphan_waste_rows
FROM waste_collection w
WHERE NOT EXISTS (
    SELECT 1 FROM country_year cy
    WHERE cy.country_id = w.country_id
      AND cy.observation_year = w.observation_year
);

SELECT COUNT(*) AS orphan_recycling_rows
FROM recycling_record r
WHERE NOT EXISTS (
    SELECT 1 FROM country_year cy
    WHERE cy.country_id = r.country_id
      AND cy.observation_year = r.observation_year
);

SELECT constraint_name, constraint_type, table_name, status, validated
FROM user_constraints
WHERE table_name IN (
    'REGION','SUBREGION','COUNTRY','DATA_SOURCE',
    'COUNTRY_YEAR','WASTE_COLLECTION','RECYCLING_RECORD'
)
ORDER BY table_name, constraint_type, constraint_name;

-- Execution-plan comparison for an indexed reporting filter.
DROP INDEX idx_countryyear_year;

EXPLAIN PLAN FOR
SELECT *
FROM country_year
WHERE observation_year = 2023;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);

CREATE INDEX idx_countryyear_year
    ON country_year(observation_year)
    TABLESPACE smartwaste_idx;

EXPLAIN PLAN FOR
SELECT *
FROM country_year
WHERE observation_year = 2023;

SELECT * FROM TABLE(DBMS_XPLAN.DISPLAY);
