-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 07_load_tables.sql
-- Phase   : IV
-- ============================================================

-- Connect directly to c_26259_jovith_smartwaste_db before running this script.

-- A controlled initial load must not be rejected by the operational write
-- restrictions. Re-enable these triggers after loading, before validation.
BEGIN
    FOR r IN (
        SELECT trigger_name
        FROM user_triggers
        WHERE trigger_name IN (
            'TRG_COUNTRY_YEAR_WRITE',
            'TRG_RECYCLING_RECORD_WRITE',
            'TRG_WASTE_COLLECTION_COMPOUND'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || r.trigger_name || ' DISABLE';
    END LOOP;
END;
/

-- Data sources
MERGE INTO data_source d
USING (
    SELECT 1 source_id, 'E' source_code, 'Eurostat' source_name FROM dual
    UNION ALL SELECT 2, 'O', 'OECD' FROM dual
    UNION ALL SELECT 3, 'U', 'UNSD estimate or questionnaire response' FROM dual
) s
ON (d.source_id = s.source_id)
WHEN NOT MATCHED THEN INSERT (source_id, source_code, source_name)
VALUES (s.source_id, s.source_code, s.source_name);

-- Regions
MERGE INTO region d
USING (
    SELECT ROW_NUMBER() OVER (ORDER BY region_name) region_id, region_name
    FROM (
        SELECT DISTINCT TRIM(region_name) region_name
        FROM stg_panel_country_year
        WHERE region_name IS NOT NULL
    )
) s
ON (d.region_name = s.region_name)
WHEN NOT MATCHED THEN INSERT (region_id, region_name)
VALUES (s.region_id, s.region_name);

-- Subregions
MERGE INTO subregion d
USING (
    SELECT
        ROW_NUMBER() OVER (ORDER BY r.region_id, x.subregion_name) subregion_id,
        r.region_id,
        x.subregion_name
    FROM (
        SELECT DISTINCT TRIM(region_name) region_name,
                        TRIM(subregion_name) subregion_name
        FROM stg_panel_country_year
        WHERE subregion_name IS NOT NULL
    ) x
    JOIN region r ON r.region_name = x.region_name
) s
ON (d.region_id = s.region_id AND d.subregion_name = s.subregion_name)
WHEN NOT MATCHED THEN INSERT (subregion_id, region_id, subregion_name)
VALUES (s.subregion_id, s.region_id, s.subregion_name);

-- Countries
MERGE INTO country d
USING (
    SELECT DISTINCT
        TO_NUMBER(TRIM(s.country_id)) country_id,
        sr.subregion_id,
        UPPER(TRIM(s.iso3)) iso3,
        TRIM(s.country_name) country_name
    FROM stg_panel_country_year s
    JOIN region r
      ON r.region_name = TRIM(s.region_name)
    JOIN subregion sr
      ON sr.region_id = r.region_id
     AND sr.subregion_name = TRIM(s.subregion_name)
) s
ON (d.country_id = s.country_id)
WHEN NOT MATCHED THEN INSERT (country_id, subregion_id, iso3, country_name)
VALUES (s.country_id, s.subregion_id, s.iso3, s.country_name);

-- Country-year facts
MERGE INTO country_year d
USING (
    SELECT
        TO_NUMBER(TRIM(country_id)) country_id,
        TO_NUMBER(TRIM(observation_year)) observation_year,
        TO_NUMBER(NULLIF(TRIM(population_1000),'')) population_1000,
        TO_NUMBER(NULLIF(TRIM(growth_rate_pct),'')) growth_rate_pct,
        TO_NUMBER(NULLIF(TRIM(pop_density),'')) pop_density_per_km2
    FROM stg_panel_country_year
) s
ON (d.country_id = s.country_id
    AND d.observation_year = s.observation_year)
WHEN NOT MATCHED THEN INSERT (
    country_id, observation_year, population_1000,
    growth_rate_pct, pop_density_per_km2
) VALUES (
    s.country_id, s.observation_year, s.population_1000,
    s.growth_rate_pct, s.pop_density_per_km2
);

-- Waste collection facts
MERGE INTO waste_collection d
USING (
    SELECT
        TO_NUMBER(TRIM(country_id)) country_id,
        TO_NUMBER(TRIM(observation_year)) observation_year,
        CASE source_collected
            WHEN 'E' THEN 1
            WHEN 'O' THEN 2
            WHEN 'U' THEN 3
            ELSE NULL
        END source_id,
        CASE
            WHEN waste_collected IS NULL THEN NULL
            ELSE TO_NUMBER(waste_collected)
        END waste_collected_1000t
    FROM stg_panel_country_year
) s
ON (d.country_id = s.country_id
    AND d.observation_year = s.observation_year)
WHEN NOT MATCHED THEN INSERT (
    country_id, observation_year, source_id, waste_collected_1000t
) VALUES (
    s.country_id, s.observation_year, s.source_id, s.waste_collected_1000t
);

-- Recycling facts; invalid percentages are converted to NULL.
MERGE INTO recycling_record d
USING (
    SELECT
        TO_NUMBER(TRIM(country_id)) country_id,
        TO_NUMBER(TRIM(observation_year)) observation_year,
        CASE source_recycled
            WHEN 'E' THEN 1
            WHEN 'O' THEN 2
            WHEN 'U' THEN 3
            ELSE NULL
        END source_id,
        CASE
            WHEN recycled_pct IS NULL THEN NULL
            WHEN TO_NUMBER(recycled_pct) BETWEEN 0 AND 100
            THEN TO_NUMBER(recycled_pct)
            ELSE NULL
        END recycled_pct
    FROM stg_panel_country_year
) s
ON (d.country_id = s.country_id
    AND d.observation_year = s.observation_year)
WHEN NOT MATCHED THEN INSERT (
    country_id, observation_year, source_id, recycled_pct
) VALUES (
    s.country_id, s.observation_year, s.source_id, s.recycled_pct
);

BEGIN
    FOR r IN (
        SELECT trigger_name
        FROM user_triggers
        WHERE trigger_name IN (
            'TRG_COUNTRY_YEAR_WRITE',
            'TRG_RECYCLING_RECORD_WRITE',
            'TRG_WASTE_COLLECTION_COMPOUND'
        )
    ) LOOP
        EXECUTE IMMEDIATE 'ALTER TRIGGER ' || r.trigger_name || ' ENABLE';
    END LOOP;
END;
/

-- Re-enable and validate all project constraints after loading.
BEGIN
    FOR r IN (
        SELECT 'ALTER TABLE ' || table_name ||
               ' MODIFY CONSTRAINT ' || constraint_name ||
               ' ENABLE VALIDATE' AS statement
        FROM user_constraints
        WHERE constraint_name LIKE 'PK_%'
           OR constraint_name LIKE 'FK_%'
           OR constraint_name LIKE 'CK_%'
           OR constraint_name LIKE 'UQ_%'
    ) LOOP
        EXECUTE IMMEDIATE r.statement;
    END LOOP;
END;
/

COMMIT;
