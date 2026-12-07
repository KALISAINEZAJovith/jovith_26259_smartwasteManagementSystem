-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_fn_waste_alert_status.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE FUNCTION fn_waste_alert_status(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE
) RETURN VARCHAR2 AS
    v_status waste_alert.alert_status%TYPE;
BEGIN
    SELECT alert_status
    INTO v_status
    FROM waste_alert
    WHERE country_id = p_country_id
      AND observation_year = p_observation_year
      AND ROWNUM = 1
    ORDER BY alert_created_at DESC;
    RETURN v_status;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'NO ALERT';
    WHEN TOO_MANY_ROWS THEN
        RETURN 'CHECK ALERTS';
    WHEN OTHERS THEN
        RETURN 'UNKNOWN';
END fn_waste_alert_status;
/
