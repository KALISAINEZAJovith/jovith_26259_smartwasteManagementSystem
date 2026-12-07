-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 02_year_over_year_change.sql
-- Phase   : V
-- ============================================================

-- Business question: Did waste collection rise or fall compared with the previous year?
SELECT country_name, observation_year, waste_collected_1000t,
       LAG(waste_collected_1000t) OVER (
           PARTITION BY country_name
           ORDER BY observation_year
       ) AS previous_year_waste,
       waste_collected_1000t -
       LAG(waste_collected_1000t) OVER (
           PARTITION BY country_name
           ORDER BY observation_year
       ) AS year_change
FROM vw_country_waste_report
WHERE waste_collected_1000t IS NOT NULL;
