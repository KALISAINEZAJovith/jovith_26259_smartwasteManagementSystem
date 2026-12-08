-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_prc_upsert_country_year.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_upsert_country_year(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE,
    p_population_1000 IN country_year.population_1000%TYPE,
    p_growth_rate_pct IN country_year.growth_rate_pct%TYPE,
    p_pop_density_per_km2 IN country_year.pop_density_per_km2%TYPE,
    p_action IN VARCHAR2,
    p_result OUT VARCHAR2
) AS
    e_invalid_action EXCEPTION;
    v_country_count PLS_INTEGER;
BEGIN
    SAVEPOINT sp_upsert_country_year;

    IF p_country_id IS NULL OR p_observation_year IS NULL THEN
        RAISE_APPLICATION_ERROR(-20011, 'Country and observation year are required.');
    END IF;
    IF p_observation_year NOT BETWEEN 2001 AND 2024 THEN
        RAISE_APPLICATION_ERROR(-20012, 'Observation year must be between 2001 and 2024.');
    END IF;
    IF p_action NOT IN ('INSERT','UPDATE') THEN
        RAISE e_invalid_action;
    END IF;
    SELECT COUNT(*)
    INTO v_country_count
    FROM country
    WHERE country_id = p_country_id;

    IF v_country_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20013, 'Country does not exist.');
    END IF;

    MERGE INTO country_year d
    USING (SELECT p_country_id country_id,
                  p_observation_year observation_year,
                  p_population_1000 population_1000,
                  p_growth_rate_pct growth_rate_pct,
                  p_pop_density_per_km2 pop_density_per_km2
           FROM dual) s
    ON (d.country_id = s.country_id
        AND d.observation_year = s.observation_year)
    WHEN MATCHED THEN UPDATE SET
        d.population_1000 = s.population_1000,
        d.growth_rate_pct = s.growth_rate_pct,
        d.pop_density_per_km2 = s.pop_density_per_km2
    WHEN NOT MATCHED THEN INSERT (
        country_id, observation_year, population_1000,
        growth_rate_pct, pop_density_per_km2
    ) VALUES (
        s.country_id, s.observation_year, s.population_1000,
        s.growth_rate_pct, s.pop_density_per_km2
    );

    p_result := 'Country-year fact saved successfully.';
EXCEPTION
    WHEN e_invalid_action THEN
        ROLLBACK TO sp_upsert_country_year;
        p_result := 'Rejected: action must be INSERT or UPDATE.';
    WHEN DUP_VAL_ON_INDEX THEN
        ROLLBACK TO sp_upsert_country_year;
        p_result := 'Rejected: this country-year fact already exists.';
    WHEN OTHERS THEN
        ROLLBACK TO sp_upsert_country_year;
        p_result := 'Rejected: ' || SQLERRM;
END prc_upsert_country_year;
/
