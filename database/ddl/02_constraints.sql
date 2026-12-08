-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_constraints.sql
-- Phase   : IV
-- ============================================================

-- Allow this script to be rerun safely after a previous execution.
BEGIN
    FOR constraint_rec IN (
        SELECT table_name, constraint_name
        FROM user_constraints
        WHERE table_name IN (
            'REGION',
            'SUBREGION',
            'COUNTRY',
            'DATA_SOURCE',
            'COUNTRY_YEAR',
            'WASTE_COLLECTION',
            'RECYCLING_RECORD'
        )
        ORDER BY CASE table_name
            WHEN 'WASTE_COLLECTION' THEN 1
            WHEN 'RECYCLING_RECORD' THEN 2
            WHEN 'COUNTRY_YEAR' THEN 3
            WHEN 'COUNTRY' THEN 4
            WHEN 'SUBREGION' THEN 5
            WHEN 'DATA_SOURCE' THEN 6
            WHEN 'REGION' THEN 7
        END
    ) LOOP
        EXECUTE IMMEDIATE
            'ALTER TABLE ' || constraint_rec.table_name ||
            ' DROP CONSTRAINT ' || constraint_rec.constraint_name;
    END LOOP;
END;
/

ALTER TABLE region
    ADD CONSTRAINT pk_region PRIMARY KEY (region_id)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE region
    ADD CONSTRAINT uq_region_name UNIQUE (region_name)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE region MODIFY (
    region_name CONSTRAINT nn_region_name NOT NULL ENABLE VALIDATE
);

ALTER TABLE subregion
    ADD CONSTRAINT pk_subregion PRIMARY KEY (subregion_id)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE subregion
    ADD CONSTRAINT uq_subregion_name UNIQUE (region_id, subregion_name)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE subregion MODIFY (
    subregion_name CONSTRAINT nn_subregion_name NOT NULL ENABLE VALIDATE
);
ALTER TABLE subregion
    ADD CONSTRAINT fk_subregion_region FOREIGN KEY (region_id)
    REFERENCES region(region_id) ENABLE VALIDATE;

ALTER TABLE country
    ADD CONSTRAINT pk_country PRIMARY KEY (country_id)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE country
    ADD CONSTRAINT uq_country_iso3 UNIQUE (iso3)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE country MODIFY (
    iso3 CONSTRAINT nn_country_iso3 NOT NULL ENABLE VALIDATE,
    country_name CONSTRAINT nn_country_name NOT NULL ENABLE VALIDATE
);
ALTER TABLE country
    ADD CONSTRAINT fk_country_subregion FOREIGN KEY (subregion_id)
    REFERENCES subregion(subregion_id) ENABLE VALIDATE;

ALTER TABLE data_source
    ADD CONSTRAINT pk_data_source PRIMARY KEY (source_id)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE data_source
    ADD CONSTRAINT uq_data_source_code UNIQUE (source_code)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE data_source MODIFY (
    source_code CONSTRAINT nn_data_source_code NOT NULL ENABLE VALIDATE,
    source_name CONSTRAINT nn_data_source_name NOT NULL ENABLE VALIDATE
);
ALTER TABLE data_source
    ADD CONSTRAINT ck_data_source_code
    CHECK (source_code IN ('E','O','U')) ENABLE VALIDATE;

ALTER TABLE country_year
    ADD CONSTRAINT pk_country_year PRIMARY KEY (country_id, observation_year)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE country_year MODIFY (
    population_1000 CONSTRAINT nn_countryyear_population NOT NULL ENABLE VALIDATE,
    growth_rate_pct CONSTRAINT nn_countryyear_growth NOT NULL ENABLE VALIDATE,
    pop_density_per_km2 CONSTRAINT nn_countryyear_density NOT NULL ENABLE VALIDATE
);
ALTER TABLE country_year
    ADD CONSTRAINT ck_country_year_year
    CHECK (observation_year BETWEEN 2001 AND 2024) ENABLE VALIDATE;
ALTER TABLE country_year
    ADD CONSTRAINT fk_countryyear_country FOREIGN KEY (country_id)
    REFERENCES country(country_id) ENABLE VALIDATE;

ALTER TABLE waste_collection
    ADD CONSTRAINT pk_waste_collection PRIMARY KEY (country_id, observation_year)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE waste_collection
    ADD CONSTRAINT ck_waste_collection_value
    CHECK (waste_collected_1000t IS NULL OR waste_collected_1000t >= 0)
    ENABLE VALIDATE;
ALTER TABLE waste_collection
    ADD CONSTRAINT fk_waste_countryyear FOREIGN KEY (country_id, observation_year)
    REFERENCES country_year(country_id, observation_year)
    ON DELETE CASCADE ENABLE VALIDATE;
ALTER TABLE waste_collection
    ADD CONSTRAINT fk_waste_source FOREIGN KEY (source_id)
    REFERENCES data_source(source_id)
    ON DELETE SET NULL ENABLE VALIDATE;
ALTER TABLE waste_collection MODIFY source_id DEFAULT 3;

ALTER TABLE recycling_record
    ADD CONSTRAINT pk_recycling_record PRIMARY KEY (country_id, observation_year)
    USING INDEX TABLESPACE smartwaste_idx
    ENABLE VALIDATE;
ALTER TABLE recycling_record
    ADD CONSTRAINT ck_recycling_record_pct
    CHECK (recycled_pct IS NULL OR recycled_pct BETWEEN 0 AND 100)
    ENABLE VALIDATE;
ALTER TABLE recycling_record
    ADD CONSTRAINT fk_recycling_countryyear FOREIGN KEY (country_id, observation_year)
    REFERENCES country_year(country_id, observation_year)
    ON DELETE CASCADE ENABLE VALIDATE;
ALTER TABLE recycling_record
    ADD CONSTRAINT fk_recycling_source FOREIGN KEY (source_id)
    REFERENCES data_source(source_id)
    ON DELETE SET NULL ENABLE VALIDATE;
ALTER TABLE recycling_record MODIFY source_id DEFAULT 3;
