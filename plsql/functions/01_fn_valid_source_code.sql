-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_fn_valid_source_code.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE FUNCTION fn_valid_source_code(
    p_source_code IN VARCHAR2
) RETURN BOOLEAN AS
BEGIN
    RETURN UPPER(TRIM(p_source_code)) IN ('E','O','U');
EXCEPTION
    WHEN OTHERS THEN
        RETURN FALSE;
END fn_valid_source_code;
/
