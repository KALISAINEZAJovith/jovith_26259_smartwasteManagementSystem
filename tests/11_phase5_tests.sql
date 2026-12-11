-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 11_phase5_tests.sql
-- Phase   : V
-- ============================================================

-- Normal, edge, invalid and compilation tests for Phase V objects.

SELECT object_name, object_type, status
FROM user_objects
WHERE object_name LIKE 'PRC_%'
   OR object_name LIKE 'FN_%'
   OR object_name LIKE 'PKG_%'
ORDER BY object_type, object_name;

SELECT name, type, line, position, text
FROM user_errors
WHERE name LIKE 'PRC_%'
   OR name LIKE 'FN_%'
   OR name LIKE 'PKG_%'
ORDER BY name, type, line;

DECLARE
    v_source_valid BOOLEAN;
    v_country_name VARCHAR2(150);
BEGIN
    v_source_valid := fn_valid_source_code('E');
    DBMS_OUTPUT.PUT_LINE('Valid source E: ' ||
        CASE WHEN v_source_valid THEN 'PASS' ELSE 'FAIL' END);

    v_source_valid := fn_valid_source_code('OR 1=1');
    DBMS_OUTPUT.PUT_LINE('SQL-injection text: ' ||
        CASE WHEN NOT v_source_valid THEN 'REJECTED/PASS'
             ELSE 'NOT REJECTED/FAIL' END);

    v_country_name := fn_country_name(380);
    DBMS_OUTPUT.PUT_LINE('Country lookup 380: ' ||
        NVL(v_country_name, 'NO DATA'));
END;
/

DECLARE
    v_waste waste_collection.waste_collected_1000t%TYPE;
    v_result VARCHAR2(400);
BEGIN
    v_waste := 12.34567;
    pkg_smart_waste.prc_record_waste(
        p_country_id => 380,
        p_observation_year => 2023,
        p_source_code => 'E',
        p_waste_1000t => v_waste,
        p_result => v_result
    );
    DBMS_OUTPUT.PUT_LINE(v_result);
    ROLLBACK;
END;
/

DECLARE
    v_result VARCHAR2(400);
    v_waste waste_collection.waste_collected_1000t%TYPE := -1;
BEGIN
    pkg_smart_waste.prc_record_waste(
        p_country_id => 380,
        p_observation_year => 2023,
        p_source_code => 'E',
        p_waste_1000t => v_waste,
        p_result => v_result
    );
    DBMS_OUTPUT.PUT_LINE(v_result);
    ROLLBACK;
END;
/
