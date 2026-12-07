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
    prc_record_waste(v_country_id, v_year, 'E', v_waste, v_result);
    DBMS_OUTPUT.PUT_LINE('Normal waste test: ' || v_result);
    ROLLBACK;
END;
/

-- Edge procedure test: zero waste is valid
DECLARE
    v_waste NUMBER := 0;
    v_result VARCHAR2(400);
BEGIN
    prc_record_waste(8, 2023, 'E', v_waste, v_result);
    DBMS_OUTPUT.PUT_LINE('Edge zero-waste test: ' || v_result);
    ROLLBACK;
END;
/

-- Invalid procedure test
DECLARE
    v_waste NUMBER := -1;
    v_result VARCHAR2(400);
BEGIN
    prc_record_waste(8, 2023, 'E', v_waste, v_result);
    DBMS_OUTPUT.PUT_LINE('Invalid negative-waste test: ' || v_result);
    ROLLBACK;
END;
/

-- Function tests
SELECT fn_valid_source_code('E') AS source_e_valid,
       fn_valid_source_code('X') AS source_x_valid
FROM dual;

SELECT fn_recycling_grade(55) AS high_grade,
       fn_recycling_grade(30) AS medium_grade,
       fn_recycling_grade(10) AS low_grade,
       fn_recycling_grade(NULL) AS missing_grade
FROM dual;
