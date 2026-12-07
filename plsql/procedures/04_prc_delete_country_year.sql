-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_prc_delete_country_year.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_delete_country_year(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE,
    p_confirm IN VARCHAR2,
    p_deleted_count OUT NUMBER,
    p_result OUT VARCHAR2
) AS
BEGIN
    SAVEPOINT sp_delete_country_year;

    IF UPPER(TRIM(p_confirm)) != 'CONFIRM' THEN
        RAISE_APPLICATION_ERROR(-20041, 'Deletion requires CONFIRM.');
    END IF;

    DELETE FROM country_year
    WHERE country_id = p_country_id
      AND observation_year = p_observation_year;

    p_deleted_count := SQL%ROWCOUNT;
    IF p_deleted_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20042, 'No country-year row was found.');
    END IF;

    p_result := 'Country-year and cascaded facts deleted.';
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO sp_delete_country_year;
        p_deleted_count := 0;
        p_result := 'Rejected: ' || SQLERRM;
END prc_delete_country_year;
/
