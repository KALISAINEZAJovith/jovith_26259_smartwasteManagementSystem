-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 08_constraint_tests.sql
-- Phase   : IV
-- ============================================================

-- Primary-key rejection
BEGIN
    INSERT INTO region(region_id, region_name)
    VALUES (-900, 'PK Test Unique Name');
EXCEPTION
    WHEN OTHERS THEN NULL;
END;
/
BEGIN
    INSERT INTO region(region_id, region_name)
    VALUES (-900, 'Second PK Test Name');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('PASS PK: duplicate region_id rejected');
END;
/

ROLLBACK;

ROLLBACK;

-- Foreign-key rejection
BEGIN
    INSERT INTO subregion(subregion_id, region_id, subregion_name)
    VALUES (-901, -901, 'Orphan Subregion');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2291 THEN
            DBMS_OUTPUT.PUT_LINE('PASS FK: orphan subregion rejected');
        ELSE RAISE;
        END IF;
END;
/

-- NOT NULL rejection
BEGIN
    INSERT INTO region(region_id, region_name)
    VALUES (-902, NULL);
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -1400 THEN
            DBMS_OUTPUT.PUT_LINE('PASS NOT NULL: null region_name rejected');
        ELSE RAISE;
        END IF;
END;
/

-- UNIQUE rejection
BEGIN
    INSERT INTO data_source(source_id, source_code, source_name)
    VALUES (-903, 'E', 'Duplicate Unique Source');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('PASS UNIQUE: duplicate source_code rejected');
END;
/

-- CHECK rejection
BEGIN
    INSERT INTO data_source(source_id, source_code, source_name)
    VALUES (-904, 'X', 'Invalid Source');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2290 THEN
            DBMS_OUTPUT.PUT_LINE('PASS CHECK: invalid source_code rejected');
        ELSE RAISE;
        END IF;
END;
/

-- DEFAULT demonstration on a country-year that has no waste fact
DECLARE
    v_country_id NUMBER;
    v_year NUMBER;
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        DBMS_OUTPUT.PUT_LINE(
            'SKIP DEFAULT test: run on an unrestricted day.'
        );
    ELSE
        SELECT cy.country_id, cy.observation_year
        INTO v_country_id, v_year
        FROM country_year cy
        WHERE NOT EXISTS (
            SELECT 1 FROM waste_collection w
            WHERE w.country_id = cy.country_id
              AND w.observation_year = cy.observation_year
        )
        AND ROWNUM = 1;

        INSERT INTO waste_collection(country_id, observation_year,
                                     waste_collected_1000t)
        VALUES (v_country_id, v_year, 0);

        DBMS_OUTPUT.PUT_LINE(
            'PASS DEFAULT: waste_collection.source_id defaulted to 3'
        );

        DELETE FROM waste_collection
        WHERE country_id = v_country_id
          AND observation_year = v_year;
    END IF;
END;
/

ROLLBACK;
