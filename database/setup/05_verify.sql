-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_verify.sql
-- Phase   : III
-- ============================================================

-- Run this script in CDB$ROOT for PDB and CDB information.
ALTER SESSION SET CONTAINER = CDB$ROOT;

SELECT pdb_name, status, open_mode
FROM cdb_pdbs
WHERE pdb_name = 'C_26259_JOVITH_SMARTWASTE_DB';

ALTER SESSION SET CONTAINER = c_26259_jovith_smartwaste_db;

BEGIN
    DBMS_XDB_CONFIG.SETHTTPSPORT(5559);
END;
/

SELECT username, default_tablespace, temporary_tablespace
FROM dba_users
WHERE username = 'JOVITH_ADMIN';

SELECT
    tablespace_name,
    file_name,
    ROUND(bytes / 1048576, 2) AS size_mb,
    autoextensible,
    ROUND(increment_by * 8192 / 1048576, 2) AS next_mb,
    ROUND(maxbytes / 1048576, 2) AS max_mb
FROM dba_data_files
WHERE tablespace_name IN ('SMARTWASTE_DATA', 'SMARTWASTE_IDX')
ORDER BY tablespace_name;

SELECT
    tablespace_name,
    file_name,
    ROUND(bytes / 1048576, 2) AS size_mb,
    autoextensible,
    ROUND(increment_by * 8192 / 1048576, 2) AS next_mb,
    ROUND(maxbytes / 1048576, 2) AS max_mb
FROM dba_temp_files
WHERE tablespace_name = 'SMARTWASTE_TEMP'
ORDER BY tablespace_name;

SELECT name, con_id, open_mode
FROM v$pdbs
WHERE name = 'C_26259_JOVITH_SMARTWASTE_DB';

ALTER SESSION SET CONTAINER = CDB$ROOT;
SELECT log_mode FROM v$database;
