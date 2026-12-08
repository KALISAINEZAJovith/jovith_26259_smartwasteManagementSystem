-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_prc_record_waste.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_record_waste(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE,
    p_source_code IN VARCHAR2,
    p_waste_1000t IN OUT waste_collection.waste_collected_1000t%TYPE,
    p_result OUT VARCHAR2
) AS
    v_source_id data_source.source_id%TYPE;
    v_parent_count PLS_INTEGER;
BEGIN
    SAVEPOINT sp_record_waste;

    IF p_waste_1000t IS NULL OR p_waste_1000t < 0 THEN
        RAISE_APPLICATION_ERROR(-20021, 'Waste must be zero or greater.');
    END IF;
    IF NOT fn_valid_source_code(p_source_code) THEN
        RAISE_APPLICATION_ERROR(-20022, 'Source code must be E, O or U.');
    END IF;
    SELECT COUNT(*)
    INTO v_parent_count
    FROM country_year
    WHERE country_id = p_country_id
      AND observation_year = p_observation_year;

    IF v_parent_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20023, 'Country-year parent does not exist.');
    END IF;

    SELECT source_id INTO v_source_id
    FROM data_source
    WHERE source_code = UPPER(TRIM(p_source_code));

    MERGE INTO waste_collection d
    USING (SELECT p_country_id country_id,
                  p_observation_year observation_year,
                  v_source_id source_id,
                  p_waste_1000t waste_collected_1000t
           FROM dual) s
    ON (d.country_id = s.country_id
        AND d.observation_year = s.observation_year)
    WHEN MATCHED THEN UPDATE SET
        d.source_id = s.source_id,
        d.waste_collected_1000t = s.waste_collected_1000t
    WHEN NOT MATCHED THEN INSERT (
        country_id, observation_year, source_id, waste_collected_1000t
    ) VALUES (
        s.country_id, s.observation_year, s.source_id, s.waste_collected_1000t
    );

    p_waste_1000t := ROUND(p_waste_1000t, 4);
    p_result := 'Waste fact saved successfully.';
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO sp_record_waste;
        p_result := 'Rejected: source code was not found.';
    WHEN OTHERS THEN
        ROLLBACK TO sp_record_waste;
        p_result := 'Rejected: ' || SQLERRM;
END prc_record_waste;
/
