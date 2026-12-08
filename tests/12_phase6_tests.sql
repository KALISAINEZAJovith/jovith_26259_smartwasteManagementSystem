-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 12_phase6_tests.sql
-- Phase   : VI
-- ============================================================

SET SERVEROUTPUT ON;

-- The restriction function returns PL/SQL BOOLEAN, so call it from PL/SQL.
DECLARE
    v_today DATE := TRUNC(SYSDATE);
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'Today=' || TO_CHAR(v_today, 'YYYY-MM-DD DY',
                            'NLS_DATE_LANGUAGE=AMERICAN') ||
        ', restricted=' ||
        CASE WHEN fn_is_restricted_action(v_today)
             THEN 'TRUE' ELSE 'FALSE' END
    );
END;
/

-- A weekend in the upcoming month isolates the holiday restriction.
DECLARE
    v_holiday_date DATE := ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1);
    v_upcoming_month_end DATE := ADD_MONTHS(
        ADD_MONTHS(TRUNC(SYSDATE, 'MM'), 1), 1);
    v_holiday_id holidays.holiday_id%TYPE;
    v_existing_count PLS_INTEGER;
BEGIN
    LOOP
        SELECT COUNT(*)
        INTO v_existing_count
        FROM holidays
        WHERE holiday_date = v_holiday_date;

        EXIT WHEN TO_CHAR(v_holiday_date, 'DY',
                          'NLS_DATE_LANGUAGE=AMERICAN') IN ('SAT', 'SUN')
                  AND v_existing_count = 0;
        v_holiday_date := v_holiday_date + 1;
        IF v_holiday_date >= v_upcoming_month_end THEN
            RAISE_APPLICATION_ERROR(-20503,
                'No unused weekend date is available next month.');
        END IF;
    END LOOP;

    v_holiday_id := holidays_seq.NEXTVAL;
    INSERT INTO holidays(holiday_id, holiday_date, holiday_name)
    VALUES (v_holiday_id, v_holiday_date,
            'Upcoming-month test holiday');

    IF NOT fn_is_restricted_action(v_holiday_date) THEN
        RAISE_APPLICATION_ERROR(-20501,
            'Holiday restriction test failed.');
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        'PASS upcoming-month holiday restriction: ' ||
        TO_CHAR(v_holiday_date, 'YYYY-MM-DD')
    );

    DELETE FROM holidays
    WHERE holiday_id = v_holiday_id;
END;
/

-- Exercise the country-year trigger using an existing row. Run once on a
-- restricted day for the denied case and once on an unrestricted day for the
-- allowed case; the audit procedure commits each outcome autonomously.
DECLARE
    v_country_id country_year.country_id%TYPE;
    v_year country_year.observation_year%TYPE;
    v_restricted BOOLEAN := fn_is_restricted_action(TRUNC(SYSDATE));
    v_denied BOOLEAN := FALSE;
BEGIN
    SELECT country_id, observation_year
    INTO v_country_id, v_year
    FROM country_year
    WHERE ROWNUM = 1;

    IF v_restricted THEN
  BEGIN
      UPDATE country_year
      SET population_1000 = population_1000
      WHERE country_id = v_country_id
        AND observation_year = v_year;
  EXCEPTION
      WHEN OTHERS THEN
          IF SQLCODE = -20401 THEN
              v_denied := TRUE;
          ELSE
              RAISE;
          END IF;
  END;

  IF v_denied THEN
      DBMS_OUTPUT.PUT_LINE('PASS restricted-day write rejected.');
  ELSE
      DBMS_OUTPUT.PUT_LINE('FAIL restricted-day write was not rejected.');
  END IF;
    ELSE
  UPDATE country_year
  SET population_1000 = population_1000
  WHERE country_id = v_country_id
    AND observation_year = v_year;

  IF SQL%ROWCOUNT <> 1 THEN
      RAISE_APPLICATION_ERROR(-20502,
          'Allowed-day trigger test did not update one row.');
  END IF;
  DBMS_OUTPUT.PUT_LINE('PASS unrestricted-day write allowed.');
    END IF;

    ROLLBACK;
END;
/

-- SQL injection test using bind variables
VARIABLE p_country_search VARCHAR2(100);
EXEC :p_country_search := '8 OR 1=1';
DECLARE
    v_lookup_result VARCHAR2(150);
BEGIN
    BEGIN
        v_lookup_result := fn_country_name(:p_country_search);
        DBMS_OUTPUT.PUT_LINE('Lookup result: ' || v_lookup_result);
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -1722 OR SQLCODE = -6502 THEN
                DBMS_OUTPUT.PUT_LINE(
                    'PASS injection-shaped bind rejected as an invalid country ID.'
                );
            ELSE
                RAISE;
            END IF;
    END;
END;
/

-- Audit log results
SELECT audit_id, audit_user, action_time, table_name,
       operation_name, result, detail
FROM audit_log
WHERE table_name = 'COUNTRY_YEAR'
ORDER BY action_time DESC;
