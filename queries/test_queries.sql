-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : test_queries.sql
-- Phase   : IV
-- ============================================================

-- Join and reporting query
SELECT *
FROM vw_country_waste_report
WHERE region_name = 'Africa'
  AND observation_year = 2023
  AND waste_collected_1000t IS NOT NULL
ORDER BY waste_collected_1000t DESC;

-- GROUP BY summary query
SELECT region_name,
       observation_year,
       country_count,
       population_1000,
       waste_collected_1000t,
       avg_recycled_pct
FROM vw_region_waste_summary
WHERE observation_year = 2023
ORDER BY waste_collected_1000t DESC;

-- Subquery: countries above the average waste value for 2023
SELECT country_name, waste_collected_1000t
FROM (
    SELECT c.country_name,
           wc.waste_collected_1000t
    FROM country c
    JOIN country_year cy ON cy.country_id = c.country_id
    JOIN waste_collection wc
      ON wc.country_id = cy.country_id
     AND wc.observation_year = cy.observation_year
    WHERE cy.observation_year = 2023
)
WHERE waste_collected_1000t >
      (
          SELECT AVG(waste_collected_1000t)
          FROM waste_collection
          WHERE observation_year = 2023
      )
ORDER BY waste_collected_1000t DESC;

-- Protected read-only view
SELECT * FROM vw_country_year_lookup
WHERE iso3 = 'KEN'
  AND observation_year BETWEEN 2020 AND 2023
ORDER BY observation_year;
