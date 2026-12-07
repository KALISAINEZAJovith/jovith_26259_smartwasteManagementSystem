-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_fn_country_name.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE FUNCTION fn_country_name(
    p_country_id IN country.country_id%TYPE
) RETURN VARCHAR2 AS
    v_country_name country.country_name%TYPE;
BEGIN
    SELECT country_name INTO v_country_name
    FROM country
    WHERE country_id = p_country_id;
    RETURN v_country_name;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'UNKNOWN COUNTRY';
    WHEN TOO_MANY_ROWS THEN
        RETURN 'AMBIGUOUS COUNTRY';
    WHEN OTHERS THEN
        RETURN 'LOOKUP ERROR';
END fn_country_name;
/
