-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 12_phase6_tests.sql
-- Phase   : VI
-- ============================================================

-- Run on the target PDB. Restricted and allowed DML results vary by real date.

DECLARE
    v_weekday_restricted BOOLEAN;
    v_weekend_restricted BOOLEAN;
    v_holiday_restricted BOOLEAN;
BEGIN
    v_weekday_restricted := fn_is_restricted_action(DATE '2026-12-14');
    v_weekend_restricted := fn_is_restricted_action(DATE '2026-12-12');
    v_holiday_restricted := fn_is_restricted_action(DATE '2027-01-01');

    DBMS_OUTPUT.PUT_LINE('Monday expected restricted: ' ||
        CASE WHEN v_weekday_restricted THEN 'PASS' ELSE 'FAIL' END);
    DBMS_OUTPUT.PUT_LINE('Saturday expected allowed: ' ||
        CASE WHEN NOT v_weekend_restricted THEN 'PASS' ELSE 'FAIL' END);
    DBMS_OUTPUT.PUT_LINE('Upcoming-month holiday expected restricted: ' ||
        CASE WHEN v_holiday_restricted THEN 'PASS' ELSE 'FAIL' END);
END;
/

-- Saturday is allowed in the live test environment. Roll back to leave data unchanged.
SAVEPOINT phase6_allowed_test;
UPDATE country_year
SET growth_rate_pct = growth_rate_pct
WHERE country_id = 380
  AND observation_year = 2023;
ROLLBACK TO phase6_allowed_test;

-- Integer, source-code and lookup bind tests are not SQL-injection inputs.
DECLARE
    v_injection BOOLEAN;
BEGIN
    v_injection := fn_valid_source_code('E'' OR 1=1 --');
    DBMS_OUTPUT.PUT_LINE('SQL injection source-code attempt: ' ||
        CASE WHEN NOT v_injection THEN 'REJECTED/PASS'
             ELSE 'NOT REJECTED/FAIL' END);
END;
/

SELECT audit_id, audit_user, action_time, table_name,
       operation_name, result, detail
FROM audit_log
ORDER BY audit_id DESC;

SELECT result, COUNT(*) AS attempt_count
FROM audit_log
GROUP BY result
ORDER BY result;
