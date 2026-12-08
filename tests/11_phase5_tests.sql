-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 11_phase5_tests.sql
-- Phase   : V
-- ============================================================

-- Normal procedure test
DECLARE
    v_country_id NUMBER := 8;
    v_year NUMBER := 2023;
    v_waste NUMBER := 1200;
    v_result VARCHAR2(400);
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        DBMS_OUTPUT.PUT_LINE(
            'SKIP normal waste test: run on an unrestricted day.'
        );
    ELSE
        prc_record_waste(v_country_id, v_year, 'E', v_waste, v_result);
        IF v_result LIKE 'Rejected:%' THEN
            RAISE_APPLICATION_ERROR(-20511, v_result);
        END IF;
        DBMS_OUTPUT.PUT_LINE('PASS normal waste test: ' || v_result);
    END IF;
    ROLLBACK;
END;
/

-- Edge procedure test: zero waste is valid
DECLARE
    v_waste NUMBER := 0;
    v_result VARCHAR2(400);
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        DBMS_OUTPUT.PUT_LINE(
            'SKIP zero-waste test: run on an unrestricted day.'
        );
    ELSE
        prc_record_waste(8, 2023, 'E', v_waste, v_result);
        IF v_result LIKE 'Rejected:%' THEN
            RAISE_APPLICATION_ERROR(-20512, v_result);
        END IF;
        DBMS_OUTPUT.PUT_LINE('PASS zero-waste test: ' || v_result);
    END IF;
    ROLLBACK;
END;
/

-- Invalid procedure test
DECLARE
    v_waste NUMBER := -1;
    v_result VARCHAR2(400);
BEGIN
    prc_record_waste(8, 2023, 'E', v_waste, v_result);
    IF v_result NOT LIKE 'Rejected:%' THEN
        RAISE_APPLICATION_ERROR(-20513,
            'Invalid negative-waste input was not rejected.');
    END IF;
    DBMS_OUTPUT.PUT_LINE('Invalid negative-waste test: ' || v_result);
    ROLLBACK;
END;
/

-- Function tests
DECLARE
BEGIN
    DBMS_OUTPUT.PUT_LINE(
        'source E valid=' ||
        CASE WHEN fn_valid_source_code('E') THEN 'TRUE' ELSE 'FALSE' END
    );
    DBMS_OUTPUT.PUT_LINE(
        'source X valid=' ||
        CASE WHEN fn_valid_source_code('X') THEN 'TRUE' ELSE 'FALSE' END
    );
END;
/

SELECT fn_recycling_grade(55) AS high_grade,
       fn_recycling_grade(30) AS medium_grade,
       fn_recycling_grade(10) AS low_grade,
       fn_recycling_grade(NULL) AS missing_grade
FROM dual;
