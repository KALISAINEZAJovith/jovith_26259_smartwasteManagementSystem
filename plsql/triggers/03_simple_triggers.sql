-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_simple_triggers.sql
-- Phase   : VI
-- ============================================================

CREATE OR REPLACE TRIGGER trg_country_year_write
BEFORE INSERT OR UPDATE OR DELETE ON country_year
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        prc_log_action('COUNTRY_YEAR',
                       CASE WHEN INSERTING THEN 'INSERT'
                            WHEN UPDATING THEN 'UPDATE'
                            ELSE 'DELETE' END,
                       'DENIED',
                       'Weekday or upcoming-month holiday rule.');
        RAISE_APPLICATION_ERROR(-20401,
            'DENIED: country-year changes are blocked on weekdays and holidays.');
    ELSE
        prc_log_action('COUNTRY_YEAR',
                       CASE WHEN INSERTING THEN 'INSERT'
                            WHEN UPDATING THEN 'UPDATE'
                            ELSE 'DELETE' END,
                       'ALLOWED',
                       'Action permitted outside restricted days.');
    END IF;
END;
/

CREATE OR REPLACE TRIGGER trg_recycling_record_write
BEFORE INSERT OR UPDATE OR DELETE ON recycling_record
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        prc_log_action('RECYCLING_RECORD',
                       CASE WHEN INSERTING THEN 'INSERT'
                            WHEN UPDATING THEN 'UPDATE'
                            ELSE 'DELETE' END,
                       'DENIED',
                       'Weekday or upcoming-month holiday rule.');
        RAISE_APPLICATION_ERROR(-20402,
            'DENIED: recycling changes are blocked on weekdays and holidays.');
    ELSE
        prc_log_action('RECYCLING_RECORD',
                       CASE WHEN INSERTING THEN 'INSERT'
                            WHEN UPDATING THEN 'UPDATE'
                            ELSE 'DELETE' END,
                       'ALLOWED',
                       'Action permitted outside restricted days.');
    END IF;
END;
/
