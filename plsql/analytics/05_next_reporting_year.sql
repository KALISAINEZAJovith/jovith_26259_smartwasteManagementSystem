-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 05_next_reporting_year.sql
-- Phase   : V
-- ============================================================

-- Business question: What is the next reported year and gap between records?
SELECT country_name, observation_year,
       LEAD(observation_year) OVER (
           PARTITION BY country_name
           ORDER BY observation_year
       ) AS next_reported_year,
       LEAD(observation_year) OVER (
           PARTITION BY country_name
           ORDER BY observation_year
       ) - observation_year AS reporting_gap
FROM vw_country_waste_report
WHERE waste_collected_1000t IS NOT NULL;
