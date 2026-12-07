-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 12_phase6_tests.sql
-- Phase   : VI
-- ============================================================

-- Weekday test
SELECT TO_CHAR(DATE '2026-12-07', 'DAY') AS test_day,
       fn_is_restricted_action(DATE '2026-12-07') AS restricted
FROM dual;

-- Weekend test
SELECT TO_CHAR(DATE '2026-12-12', 'DAY') AS test_day,
       fn_is_restricted_action(DATE '2026-12-12') AS restricted
FROM dual;

-- Upcoming-month holiday test
INSERT INTO holidays(holiday_id, holiday_date, holiday_name)
VALUES (holidays_seq.NEXTVAL,
        ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1),
        'Upcoming-month test holiday');

SELECT holiday_date,
       fn_is_restricted_action(holiday_date) AS restricted
FROM holidays
WHERE holiday_name = 'Upcoming-month test holiday';

DELETE FROM holidays
WHERE holiday_name = 'Upcoming-month test holiday';

-- SQL injection test using bind variables
VARIABLE p_country_search VARCHAR2(100);
EXEC :p_country_search := '8 OR 1=1';
SELECT fn_country_name(:p_country_search) AS lookup_result
FROM dual;

-- Audit log results
SELECT audit_id, audit_user, action_time, table_name,
       operation_name, result, detail
FROM audit_log
ORDER BY action_time DESC;
