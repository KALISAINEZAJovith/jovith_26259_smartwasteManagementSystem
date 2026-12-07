-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_waste_ranking.sql
-- Phase   : V
-- ============================================================

-- Business question: Which country-year observations collected the most waste?
SELECT country_name, observation_year, waste_collected_1000t,
       DENSE_RANK() OVER (
           ORDER BY waste_collected_1000t DESC NULLS LAST
       ) AS waste_rank
FROM vw_country_waste_report
WHERE observation_year = 2023
  AND waste_collected_1000t IS NOT NULL
FETCH FIRST 20 ROWS ONLY;
