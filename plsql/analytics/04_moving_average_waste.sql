-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_moving_average_waste.sql
-- Phase   : V
-- ============================================================

-- Business question: What is the three-year trend for a country's waste?
SELECT country_name, observation_year, waste_collected_1000t,
       AVG(waste_collected_1000t) OVER (
           PARTITION BY country_name
           ORDER BY observation_year
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS three_year_average
FROM vw_country_waste_report
WHERE waste_collected_1000t IS NOT NULL;
