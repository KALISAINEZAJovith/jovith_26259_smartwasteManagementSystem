-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_access_control.sql
-- Phase   : VI
-- ============================================================

CREATE ROLE swm_reader;
CREATE ROLE swm_writer;
CREATE ROLE swm_auditor;

GRANT SELECT ON vw_country_waste_report TO swm_reader;
GRANT SELECT ON vw_region_waste_summary TO swm_reader;
GRANT SELECT ON vw_country_year_lookup TO swm_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON country_year TO swm_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON waste_collection TO swm_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON recycling_record TO swm_writer;
GRANT EXECUTE ON prc_record_waste TO swm_writer;
GRANT EXECUTE ON prc_record_recycling TO swm_writer;

GRANT SELECT ON audit_log TO swm_auditor;
GRANT SELECT ON holidays TO swm_auditor;

-- Create a separate demo account only after replacing the placeholder password:
-- CREATE USER swm_readonly IDENTIFIED BY "<your_password>";
-- GRANT CREATE SESSION, swm_reader TO swm_readonly;
