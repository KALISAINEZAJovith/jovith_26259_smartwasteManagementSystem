-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : scheduled_waste_monitor.sql
-- Phase   : IV Innovation
-- ============================================================

-- Run in c_26259_jovith_smartwaste_db as jovith_admin.

CREATE TABLE waste_alert (
    alert_id NUMBER(10),
    country_id NUMBER(10),
    observation_year NUMBER(4),
    waste_collected_1000t NUMBER(18,4),
    threshold_1000t NUMBER(18,4),
    alert_status VARCHAR2(20) DEFAULT 'OPEN',
    alert_created_at TIMESTAMP DEFAULT SYSTIMESTAMP
) TABLESPACE smartwaste_data;

ALTER TABLE waste_alert
    ADD CONSTRAINT pk_waste_alert PRIMARY KEY (alert_id)
    USING INDEX TABLESPACE smartwaste_idx ENABLE VALIDATE;

ALTER TABLE waste_alert
    ADD CONSTRAINT fk_alert_countryyear
    FOREIGN KEY (country_id, observation_year)
    REFERENCES country_year(country_id, observation_year)
    ON DELETE CASCADE ENABLE VALIDATE;

ALTER TABLE waste_alert
    ADD CONSTRAINT ck_waste_alert_status
    CHECK (alert_status IN ('OPEN','ACKNOWLEDGED','CLOSED'))
    ENABLE VALIDATE;

CREATE SEQUENCE waste_alert_seq
    START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE OR REPLACE PROCEDURE monitor_waste_threshold(
    p_threshold_1000t IN NUMBER DEFAULT 10000,
    p_year IN NUMBER DEFAULT NULL
) AS
BEGIN
    FOR alert_row IN (
        SELECT wc.country_id,
               wc.observation_year,
               wc.waste_collected_1000t
        FROM waste_collection wc
        WHERE wc.waste_collected_1000t >= p_threshold_1000t
          AND (p_year IS NULL OR wc.observation_year = p_year)
          AND NOT EXISTS (
              SELECT 1
              FROM waste_alert wa
              WHERE wa.country_id = wc.country_id
                AND wa.observation_year = wc.observation_year
                AND wa.alert_status = 'OPEN'
          )
    ) LOOP
        INSERT INTO waste_alert(
            alert_id,
            country_id,
            observation_year,
            waste_collected_1000t,
            threshold_1000t,
            alert_status
        ) VALUES (
            waste_alert_seq.NEXTVAL,
            alert_row.country_id,
            alert_row.observation_year,
            alert_row.waste_collected_1000t,
            p_threshold_1000t,
            'OPEN'
        );
    END LOOP;

    COMMIT;
END monitor_waste_threshold;
/

-- Run once at the end of setup.
BEGIN
    monitor_waste_threshold(10000, NULL);
END;
/

-- The local administrator may enable this repeatable job after the PDB opens.
BEGIN
    DBMS_SCHEDULER.CREATE_JOB(
        job_name => 'JOB_MONITOR_WASTE_THRESHOLD',
        job_type => 'PLSQL_BLOCK',
        job_action => 'BEGIN monitor_waste_threshold(10000, NULL); END;',
        start_date => SYSTIMESTAMP,
        repeat_interval => 'FREQ=DAILY; BYHOUR=6',
        enabled => FALSE,
        comments => 'Creates open waste alerts for country-year waste observations above the configured threshold.'
    );
END;
/
