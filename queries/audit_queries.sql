-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : audit_queries.sql
-- Phase   : VI
-- ============================================================

SELECT result, COUNT(*) AS attempt_count
FROM audit_log
GROUP BY result
ORDER BY result;

SELECT table_name, operation_name, COUNT(*) AS denied_count
FROM audit_log
WHERE result = 'DENIED'
GROUP BY table_name, operation_name
ORDER BY denied_count DESC;

SELECT audit_id, audit_user, action_time,
       table_name, operation_name, result, detail
FROM audit_log
ORDER BY action_time DESC;
