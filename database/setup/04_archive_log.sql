-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_archive_log.sql
-- Phase   : III
-- ============================================================

-- Archive logging belongs to the CDB, not to an individual PDB.
-- ARCHIVELOG mode is stored and managed by the whole container database.
-- Enabling it on one PDB would not affect the CDB or another PDB.
-- Use SYSDBA and restart the CDB; do not run this on a shared lab server.

-- Run in CDB$ROOT as SYSDBA to inspect the archive log mode.
ALTER SESSION SET CONTAINER = CDB$ROOT;
SELECT log_mode FROM v$database;

-- LOCAL INSTALLATION ONLY:
-- 1. Connect to CDB$ROOT as SYSDBA.
-- 2. SHUTDOWN IMMEDIATE;
-- 3. STARTUP MOUNT;
-- 4. ALTER DATABASE ARCHIVELOG;
-- 5. ALTER DATABASE OPEN;
-- 6. SELECT log_mode FROM v$database;
--
-- Do not execute steps 2–5 on the shared lab server.
