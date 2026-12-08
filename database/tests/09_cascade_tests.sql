-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 09_cascade_tests.sql
-- Phase   : IV
-- ============================================================

SAVEPOINT cascade_test_start;

-- ON DELETE CASCADE: delete an existing country-year and show child counts.
DECLARE
    v_country_id NUMBER;
    v_year NUMBER;
    v_waste_count NUMBER;
    v_recycling_count NUMBER;
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        DBMS_OUTPUT.PUT_LINE(
            'SKIP CASCADE test: country-year writes are restricted today.'
        );
    ELSE
        SELECT cy.country_id, cy.observation_year
        INTO v_country_id, v_year
        FROM country_year cy
        WHERE EXISTS (
            SELECT 1 FROM waste_collection w
            WHERE w.country_id = cy.country_id
              AND w.observation_year = cy.observation_year
        )
        AND ROWNUM = 1;

        DELETE FROM country_year
        WHERE country_id = v_country_id
          AND observation_year = v_year;

        SELECT COUNT(*) INTO v_waste_count
        FROM waste_collection
        WHERE country_id = v_country_id
          AND observation_year = v_year;

        SELECT COUNT(*) INTO v_recycling_count
        FROM recycling_record
        WHERE country_id = v_country_id
          AND observation_year = v_year;

        DBMS_OUTPUT.PUT_LINE(
            'CASCADE waste=' || v_waste_count ||
            ', recycling=' || v_recycling_count
        );
    END IF;
END;
/

-- ON DELETE SET NULL: source 1 deletion is rolled back after demonstration.
DECLARE
    v_before NUMBER;
    v_after NUMBER;
BEGIN
    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        DBMS_OUTPUT.PUT_LINE(
            'SKIP SET NULL test: run on an unrestricted day.'
        );
    ELSE
        SELECT COUNT(*) INTO v_before
        FROM waste_collection
        WHERE source_id = 1;

        DELETE FROM data_source
        WHERE source_id = 1;

        SELECT COUNT(*) INTO v_after
        FROM waste_collection
        WHERE source_id IS NULL;

        DBMS_OUTPUT.PUT_LINE(
            'SET NULL: source 1 removed; waste rows source_id now null=' ||
            v_after || ' (before=' || v_before || ')'
        );
    END IF;
END;
/

-- NO ACTION: country with country-year history cannot be deleted.
BEGIN
    DELETE FROM country
    WHERE country_id = (
        SELECT MIN(country_id) FROM country_year
    );
    DBMS_OUTPUT.PUT_LINE('NO ACTION: unexpected delete success');
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -2292 THEN
            DBMS_OUTPUT.PUT_LINE('PASS NO ACTION: country delete rejected');
        ELSE RAISE;
        END IF;
END;
/

ROLLBACK TO cascade_test_start;
