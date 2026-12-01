-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_create_user.sql
-- Phase   : III
-- ============================================================

-- Run this script as SYS, or another CDB user with local PDB privileges.
ALTER SESSION SET CONTAINER = c_26259_jovith_smartwaste_db;

DECLARE
    l_user_count NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO l_user_count
    FROM dba_users
    WHERE username = 'JOVITH_ADMIN';

    IF l_user_count = 0 THEN
        EXECUTE IMMEDIATE 'CREATE USER jovith_admin IDENTIFIED BY jovith';
    END IF;
END;
/

GRANT DBA TO jovith_admin;
