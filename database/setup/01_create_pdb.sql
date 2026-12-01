-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_create_pdb.sql
-- Phase   : III
-- ============================================================

-- Run this script as a CDB user with SYSDBA privileges.
ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE c_26259_jovith_smartwaste_db
    ADMIN USER jovith_admin IDENTIFIED BY jovith
    FILE_NAME_CONVERT=
        ('C:\ORACLE21C\ORADATA\ORCL\PDBSEED',
         'C:\ORACLE21C\ORADATA\ORCL\C_26259_JOVITH_SMARTWASTE_DB');

ALTER PLUGGABLE DATABASE c_26259_jovith_smartwaste_db OPEN;
ALTER PLUGGABLE DATABASE c_26259_jovith_smartwaste_db SAVE STATE;
