-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_verify.sql
-- Phase   : III
-- ============================================================

-- Connect directly to the target PDB before running this script.
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS current_container
FROM dual;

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
