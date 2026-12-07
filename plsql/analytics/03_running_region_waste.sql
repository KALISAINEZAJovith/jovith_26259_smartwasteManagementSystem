-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_running_region_waste.sql
-- Phase   : V
-- ============================================================

-- Business question: What is the running waste total within each region over time?
SELECT region_name, observation_year, waste_collected_1000t,
       SUM(waste_collected_1000t) OVER (
           PARTITION BY region_name
           ORDER BY observation_year
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS running_waste_1000t
FROM vw_region_waste_summary
WHERE waste_collected_1000t IS NOT NULL;
