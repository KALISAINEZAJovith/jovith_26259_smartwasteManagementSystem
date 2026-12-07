-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_holidays_audit.sql
-- Phase   : VI
-- ============================================================

CREATE TABLE holidays (
    holiday_id NUMBER(10),
    holiday_date DATE,
    holiday_name VARCHAR2(100)
) TABLESPACE smartwaste_data;

ALTER TABLE holidays
    ADD CONSTRAINT pk_holidays PRIMARY KEY (holiday_id)
    USING INDEX TABLESPACE smartwaste_idx ENABLE VALIDATE;

ALTER TABLE holidays
    ADD CONSTRAINT uq_holidays_date UNIQUE (holiday_date)
    USING INDEX TABLESPACE smartwaste_idx ENABLE VALIDATE;

ALTER TABLE holidays
    ADD CONSTRAINT ck_holidays_date
    CHECK (holiday_date IS NOT NULL) ENABLE VALIDATE;

CREATE SEQUENCE holidays_seq START WITH 1 INCREMENT BY 1 NOCACHE;

CREATE TABLE audit_log (
    audit_id NUMBER(12),
    audit_user VARCHAR2(128),
    action_time TIMESTAMP,
    table_name VARCHAR2(128),
    operation_name VARCHAR2(20),
    result VARCHAR2(10),
    detail VARCHAR2(400)
) TABLESPACE smartwaste_data;

ALTER TABLE audit_log
    ADD CONSTRAINT pk_audit_log PRIMARY KEY (audit_id)
    USING INDEX TABLESPACE smartwaste_idx ENABLE VALIDATE;

ALTER TABLE audit_log
    ADD CONSTRAINT ck_audit_result
    CHECK (result IN ('ALLOWED','DENIED')) ENABLE VALIDATE;

CREATE SEQUENCE audit_log_seq START WITH 1 INCREMENT BY 1 NOCACHE;
