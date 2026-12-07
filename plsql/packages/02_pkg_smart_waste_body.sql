-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_pkg_smart_waste_body.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PACKAGE BODY pkg_smart_waste AS
    g_valid_year_min CONSTANT NUMBER := 2001;
    g_valid_year_max CONSTANT NUMBER := 2024;

    FUNCTION fn_private_valid_year(
        p_year IN NUMBER
    ) RETURN BOOLEAN IS
    BEGIN
        RETURN p_year BETWEEN g_valid_year_min AND g_valid_year_max;
    END fn_private_valid_year;

    PROCEDURE prc_record_waste(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE,
        p_source_code IN VARCHAR2,
        p_waste_1000t IN OUT waste_collection.waste_collected_1000t%TYPE,
        p_result OUT VARCHAR2
    ) AS
        v_source_id data_source.source_id%TYPE;
    BEGIN
        SAVEPOINT sp_pkg_record_waste;

        IF NOT fn_private_valid_year(p_observation_year) THEN
            RAISE_APPLICATION_ERROR(-20301, 'Observation year is outside 2001-2024.');
        END IF;
        IF p_waste_1000t IS NULL OR p_waste_1000t < 0 THEN
            RAISE_APPLICATION_ERROR(-20302, 'Waste value must be zero or greater.');
        END IF;

        SELECT source_id INTO v_source_id
        FROM data_source
        WHERE source_code = UPPER(TRIM(p_source_code));

        MERGE INTO waste_collection d
        USING (
            SELECT p_country_id country_id,
                   p_observation_year observation_year,
                   v_source_id source_id,
                   p_waste_1000t waste_collected_1000t
            FROM dual
        ) s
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
        p_result := 'Waste fact saved by package.';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ROLLBACK TO sp_pkg_record_waste;
            p_result := 'Rejected: source code or parent record was not found.';
        WHEN OTHERS THEN
            ROLLBACK TO sp_pkg_record_waste;
            p_result := 'Rejected: ' || SQLERRM;
    END prc_record_waste;

    FUNCTION fn_waste_per_capita(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE
    ) RETURN NUMBER AS
        v_waste_1000t waste_collection.waste_collected_1000t%TYPE;
        v_population_1000 country_year.population_1000%TYPE;
    BEGIN
        SELECT wc.waste_collected_1000t, cy.population_1000
        INTO v_waste_1000t, v_population_1000
        FROM waste_collection wc
        JOIN country_year cy
          ON cy.country_id = wc.country_id
         AND cy.observation_year = wc.observation_year
        WHERE wc.country_id = p_country_id
          AND wc.observation_year = p_observation_year;

        IF v_waste_1000t IS NULL
           OR v_population_1000 IS NULL
           OR v_population_1000 <= 0 THEN
            RETURN NULL;
        END IF;
        RETURN ROUND((v_waste_1000t * 1000000) / (v_population_1000 * 1000), 3);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
        WHEN OTHERS THEN
            RETURN NULL;
    END fn_waste_per_capita;

    FUNCTION fn_recycling_grade(
        p_recycled_pct IN recycling_record.recycled_pct%TYPE
    ) RETURN VARCHAR2 AS
    BEGIN
        IF p_recycled_pct IS NULL THEN RETURN 'NO DATA'; END IF;
        IF p_recycled_pct >= 50 THEN RETURN 'HIGH'; END IF;
        IF p_recycled_pct >= 25 THEN RETURN 'MEDIUM'; END IF;
        RETURN 'LOW';
    EXCEPTION
        WHEN OTHERS THEN
            RETURN 'UNKNOWN';
    END fn_recycling_grade;

    PROCEDURE prc_record_recycling(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE,
        p_source_code IN VARCHAR2,
        p_recycled_pct IN recycling_record.recycled_pct%TYPE,
        p_result OUT VARCHAR2
    ) AS
        v_source_id data_source.source_id%TYPE;
    BEGIN
        SAVEPOINT sp_pkg_record_recycling;
        IF NOT fn_private_valid_year(p_observation_year) THEN
            RAISE_APPLICATION_ERROR(-20303, 'Observation year is outside 2001-2024.');
        END IF;
        IF p_recycled_pct IS NULL
           OR p_recycled_pct NOT BETWEEN 0 AND 100 THEN
            RAISE_APPLICATION_ERROR(-20304, 'Recycling percentage must be 0-100.');
        END IF;

        SELECT source_id INTO v_source_id
        FROM data_source
        WHERE source_code = UPPER(TRIM(p_source_code));

        MERGE INTO recycling_record d
        USING (
            SELECT p_country_id country_id,
                   p_observation_year observation_year,
                   v_source_id source_id,
                   p_recycled_pct recycled_pct
            FROM dual
        ) s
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

        p_result := 'Recycling fact saved by package.';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            ROLLBACK TO sp_pkg_record_recycling;
            p_result := 'Rejected: source code or parent record was not found.';
        WHEN OTHERS THEN
            ROLLBACK TO sp_pkg_record_recycling;
            p_result := 'Rejected: ' || SQLERRM;
    END prc_record_recycling;
END pkg_smart_waste;
/
