-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 06_clean.sql
-- Phase   : IV
-- ============================================================

-- Connect directly to c_26259_jovith_smartwaste_db before running this script.

-- Show raw staging counts before cleaning.
SELECT COUNT(*) AS staging_rows FROM stg_panel_country_year;

-- Trim character columns: report the number of changed rows.
DECLARE
    v_changed NUMBER;
BEGIN
    UPDATE stg_panel_country_year
    SET country_id = TRIM(country_id),
        iso3 = TRIM(iso3),
        country_name = TRIM(country_name),
        subregion_name = TRIM(subregion_name),
        region_name = TRIM(region_name),
        observation_year = TRIM(observation_year),
        source_collected = TRIM(source_collected),
        source_recycled = TRIM(source_recycled),
        waste_collected = TRIM(waste_collected),
        recycled_pct = TRIM(recycled_pct),
        population_1000 = TRIM(population_1000),
        growth_rate_pct = TRIM(growth_rate_pct),
        pop_density = TRIM(pop_density),
        waste_kg_per_capita = TRIM(waste_kg_per_capita);
    v_changed := SQL%ROWCOUNT;
    DBMS_OUTPUT.PUT_LINE('trim_changed_rows=' || v_changed);
END;
/

-- Convert blank text fields to SQL NULL.
DECLARE
    v_changed NUMBER;
BEGIN
    UPDATE stg_panel_country_year
    SET source_collected = NULLIF(source_collected, ''),
        source_recycled = NULLIF(source_recycled, ''),
        waste_collected = NULLIF(waste_collected, ''),
        recycled_pct = NULLIF(recycled_pct, ''),
        waste_kg_per_capita = NULLIF(waste_kg_per_capita, '');
    v_changed := SQL%ROWCOUNT;
    DBMS_OUTPUT.PUT_LINE('blank_to_null_updated_rows=' || v_changed);
END;
/

-- Merge known source-repository encoding variants into readable names.
UPDATE stg_panel_country_year
SET country_name = 'Curacao'
WHERE country_name LIKE 'Cura%';

UPDATE stg_panel_country_year
SET country_name = 'Reunion'
WHERE country_name LIKE 'R%union';

UPDATE stg_panel_country_year
SET country_name = 'Turkiye'
WHERE country_name LIKE 'Turkiye%' OR country_name LIKE 'T%kiye';

-- Remove exact duplicate country-year rows, retaining the lowest ROWID.
DECLARE
    v_removed NUMBER;
BEGIN
    DELETE FROM stg_panel_country_year s
    WHERE s.rowid > (
        SELECT MIN(s2.rowid)
        FROM stg_panel_country_year s2
        WHERE s2.country_id = s.country_id
          AND s2.observation_year = s.observation_year
    );
    v_removed := SQL%ROWCOUNT;
    DBMS_OUTPUT.PUT_LINE('duplicate_rows_removed=' || v_removed);
END;
/

-- Quality findings after trimming and duplicate removal.
SELECT COUNT(*) AS missing_waste FROM stg_panel_country_year
WHERE waste_collected IS NULL;

SELECT COUNT(*) AS missing_recycling FROM stg_panel_country_year
WHERE recycled_pct IS NULL;

SELECT COUNT(*) AS recycling_out_of_range
FROM stg_panel_country_year
WHERE recycled_pct IS NOT NULL
  AND (TO_NUMBER(recycled_pct) < 0 OR TO_NUMBER(recycled_pct) > 100);

COMMIT;
