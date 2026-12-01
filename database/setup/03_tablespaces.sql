-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_tablespaces.sql
-- Phase   : III
-- ============================================================

-- Run this script while connected to c_26259_jovith_smartwaste_db.
ALTER SESSION SET CONTAINER = c_26259_jovith_smartwaste_db;

CREATE TABLESPACE smartwaste_data
    DATAFILE 'smartwaste_data01.dbf'
    SIZE 100M
    AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE smartwaste_idx
    DATAFILE 'smartwaste_idx01.dbf'
    SIZE 50M
    AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE smartwaste_temp
    TEMPFILE 'smartwaste_temp01.dbf'
    SIZE 50M
    AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER jovith_admin
    DEFAULT TABLESPACE smartwaste_data
    TEMPORARY TABLESPACE smartwaste_temp;

ALTER USER jovith_admin
    QUOTA UNLIMITED ON smartwaste_data;

ALTER USER jovith_admin
    QUOTA UNLIMITED ON smartwaste_idx;
