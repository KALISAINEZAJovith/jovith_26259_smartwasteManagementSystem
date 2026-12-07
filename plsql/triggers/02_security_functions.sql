-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_security_functions.sql
-- Phase   : VI
-- ============================================================

CREATE OR REPLACE FUNCTION fn_is_restricted_action(
    p_test_date IN DATE DEFAULT TRUNC(SYSDATE)
) RETURN BOOLEAN AS
    v_upcoming_month_start DATE := ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1);
    v_upcoming_month_end DATE := ADD_MONTHS(v_upcoming_month_start, 1);
    v_holiday_count NUMBER;
BEGIN
    IF TO_CHAR(p_test_date, 'DY',
               'NLS_DATE_LANGUAGE=AMERICAN') IN ('MON','TUE','WED','THU','FRI') THEN
        RETURN TRUE;
    END IF;

    SELECT COUNT(*)
    INTO v_holiday_count
    FROM holidays
    WHERE holiday_date = p_test_date
      AND holiday_date >= v_upcoming_month_start
      AND holiday_date < v_upcoming_month_end;

    RETURN v_holiday_count > 0;
EXCEPTION
    WHEN OTHERS THEN
        RETURN TRUE;
END fn_is_restricted_action;
/

CREATE OR REPLACE PROCEDURE prc_log_action(
    p_table_name IN VARCHAR2,
    p_operation_name IN VARCHAR2,
    p_result IN VARCHAR2,
    p_detail IN VARCHAR2 DEFAULT NULL
) AS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO audit_log (
        audit_id, audit_user, action_time,
        table_name, operation_name, result, detail
    ) VALUES (
        audit_log_seq.NEXTVAL,
        SYS_CONTEXT('USERENV','SESSION_USER'),
        SYSTIMESTAMP,
        SUBSTR(p_table_name,1,128),
        SUBSTR(p_operation_name,1,20),
        p_result,
        SUBSTR(p_detail,1,400)
    );
    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
END prc_log_action;
/
