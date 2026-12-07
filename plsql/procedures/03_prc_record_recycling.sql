-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_prc_record_recycling.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_record_recycling(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE,
    p_source_code IN VARCHAR2,
    p_recycled_pct IN recycling_record.recycled_pct%TYPE,
    p_result OUT VARCHAR2
) AS
    v_source_id data_source.source_id%TYPE;
BEGIN
    SAVEPOINT sp_record_recycling;

    IF p_recycled_pct IS NULL
       OR p_recycled_pct NOT BETWEEN 0 AND 100 THEN
        RAISE_APPLICATION_ERROR(-20031, 'Recycling percentage must be from 0 to 100.');
    END IF;
    IF NOT fn_valid_source_code(p_source_code) THEN
        RAISE_APPLICATION_ERROR(-20032, 'Source code must be E, O or U.');
    END IF;

    SELECT source_id INTO v_source_id
    FROM data_source
    WHERE source_code = UPPER(TRIM(p_source_code));

    MERGE INTO recycling_record d
    USING (SELECT p_country_id country_id,
                  p_observation_year observation_year,
                  v_source_id source_id,
                  p_recycled_pct recycled_pct
           FROM dual) s
    ON (d.country_id = s.country_id
        AND d.observation_year = s.observation_year)
    WHEN MATCHED THEN UPDATE SET
        d.source_id = s.source_id,
        d.recycled_pct = s.recycled_pct
    WHEN NOT MATCHED THEN INSERT (
        country_id, observation_year, source_id, recycled_pct
    ) VALUES (
        s.country_id, s.observation_year, s.source_id, s.recycled_pct
    );

    p_result := 'Recycling fact saved successfully.';
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        ROLLBACK TO sp_record_recycling;
        p_result := 'Rejected: source code was not found.';
    WHEN OTHERS THEN
        ROLLBACK TO sp_record_recycling;
        p_result := 'Rejected: ' || SQLERRM;
END prc_record_recycling;
/
