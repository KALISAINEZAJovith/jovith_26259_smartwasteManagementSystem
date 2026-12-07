-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_prc_bulk_create_waste_alerts.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PROCEDURE prc_bulk_create_waste_alerts(
    p_threshold_1000t IN NUMBER,
    p_observation_year IN country_year.observation_year%TYPE DEFAULT NULL,
    p_created_count OUT NUMBER,
    p_result OUT VARCHAR2
) AS
    CURSOR cur_waste_over_threshold IS
        SELECT wc.country_id,
               wc.observation_year,
               wc.waste_collected_1000t
        FROM waste_collection wc
        WHERE wc.waste_collected_1000t >= p_threshold_1000t
          AND (p_observation_year IS NULL
               OR wc.observation_year = p_observation_year)
          AND NOT EXISTS (
              SELECT 1
              FROM waste_alert wa
              WHERE wa.country_id = wc.country_id
                AND wa.observation_year = wc.observation_year
                AND wa.alert_status = 'OPEN'
          );

    TYPE typ_waste_alert_row IS TABLE OF cur_waste_over_threshold%ROWTYPE;
    t_alert_rows typ_waste_alert_row;
BEGIN
    SAVEPOINT sp_bulk_alerts;

    IF p_threshold_1000t IS NULL OR p_threshold_1000t < 0 THEN
        RAISE_APPLICATION_ERROR(-20051, 'Alert threshold must be zero or greater.');
    END IF;

    OPEN cur_waste_over_threshold;
    FETCH cur_waste_over_threshold BULK COLLECT INTO t_alert_rows;
    CLOSE cur_waste_over_threshold;

    FORALL v_index IN INDICES OF t_alert_rows
        INSERT INTO waste_alert (
            alert_id, country_id, observation_year,
            waste_collected_1000t, threshold_1000t, alert_status
        ) VALUES (
            waste_alert_seq.NEXTVAL,
            t_alert_rows(v_index).country_id,
            t_alert_rows(v_index).observation_year,
            t_alert_rows(v_index).waste_collected_1000t,
            p_threshold_1000t,
            'OPEN'
        );

    p_created_count := SQL%ROWCOUNT;
    p_result := p_created_count || ' waste alerts created.';
EXCEPTION
    WHEN OTHERS THEN
        IF cur_waste_over_threshold%ISOPEN THEN
            CLOSE cur_waste_over_threshold;
        END IF;
        ROLLBACK TO sp_bulk_alerts;
        p_created_count := 0;
        p_result := 'Rejected: ' || SQLERRM;
END prc_bulk_create_waste_alerts;
/
