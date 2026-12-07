-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_fn_recycling_grade.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE FUNCTION fn_recycling_grade(
    p_recycled_pct IN recycling_record.recycled_pct%TYPE
) RETURN VARCHAR2 AS
BEGIN
    IF p_recycled_pct IS NULL THEN
        RETURN 'NO DATA';
    END IF;
    IF p_recycled_pct >= 50 THEN
        RETURN 'HIGH';
    END IF;
    IF p_recycled_pct >= 25 THEN
        RETURN 'MEDIUM';
    END IF;
    RETURN 'LOW';
EXCEPTION
    WHEN VALUE_ERROR THEN
        RETURN 'INVALID';
    WHEN OTHERS THEN
        RETURN 'UNKNOWN';
END fn_recycling_grade;
/
