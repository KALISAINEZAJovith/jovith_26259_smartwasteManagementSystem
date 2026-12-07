-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_compound_trigger.sql
-- Phase   : VI
-- ============================================================

CREATE OR REPLACE TRIGGER trg_waste_collection_compound
FOR INSERT OR UPDATE OR DELETE ON waste_collection
COMPOUND TRIGGER

BEFORE STATEMENT IS
    v_operation VARCHAR2(20);
BEGIN
    IF INSERTING THEN v_operation := 'INSERT';
    ELSIF UPDATING THEN v_operation := 'UPDATE';
    ELSE v_operation := 'DELETE';
    END IF;

    IF fn_is_restricted_action(TRUNC(SYSDATE)) THEN
        prc_log_action('WASTE_COLLECTION',
                       v_operation,
                       'DENIED',
                       'Compound-trigger weekday or holiday rule.');
        RAISE_APPLICATION_ERROR(-20403,
            'DENIED: waste collection changes are blocked on weekdays and holidays.');
    ELSE
        prc_log_action('WASTE_COLLECTION',
                       v_operation,
                       'ALLOWED',
                       'Compound trigger permitted this statement.');
    END IF;
END BEFORE STATEMENT;

END trg_waste_collection_compound;
/
