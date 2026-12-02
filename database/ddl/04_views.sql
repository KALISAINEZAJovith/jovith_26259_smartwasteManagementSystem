-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 04_views.sql
-- Phase   : IV
-- ============================================================

-- Reporting view joining geographic, population, waste and recycling facts.
CREATE OR REPLACE VIEW vw_country_waste_report AS
SELECT
    r.region_name,
    sr.subregion_name,
    c.iso3,
    c.country_name,
    cy.observation_year,
    cy.population_1000,
    wc.waste_collected_1000t,
    ws.source_code AS collection_source,
    rr.recycled_pct,
    rs.source_code AS recycling_source
FROM region r
JOIN subregion sr ON sr.region_id = r.region_id
JOIN country c ON c.subregion_id = sr.subregion_id
JOIN country_year cy ON cy.country_id = c.country_id
LEFT JOIN waste_collection wc
    ON wc.country_id = cy.country_id
   AND wc.observation_year = cy.observation_year
LEFT JOIN data_source ws ON ws.source_id = wc.source_id
LEFT JOIN recycling_record rr
    ON rr.country_id = cy.country_id
   AND rr.observation_year = cy.observation_year
LEFT JOIN data_source rs ON rs.source_id = rr.source_id;

-- Summary view for management reporting.
CREATE OR REPLACE VIEW vw_region_waste_summary AS
SELECT
    r.region_name,
    cy.observation_year,
    COUNT(DISTINCT c.country_id) AS country_count,
    SUM(cy.population_1000) AS population_1000,
    SUM(wc.waste_collected_1000t) AS waste_collected_1000t,
    AVG(rr.recycled_pct) AS avg_recycled_pct
FROM region r
JOIN subregion sr ON sr.region_id = r.region_id
JOIN country c ON c.subregion_id = sr.subregion_id
JOIN country_year cy ON cy.country_id = c.country_id
LEFT JOIN waste_collection wc
    ON wc.country_id = cy.country_id
   AND wc.observation_year = cy.observation_year
LEFT JOIN recycling_record rr
    ON rr.country_id = cy.country_id
   AND rr.observation_year = cy.observation_year
GROUP BY r.region_name, cy.observation_year;

-- Protected read-only view for public/management retrieval.
CREATE OR REPLACE VIEW vw_country_year_lookup AS
SELECT
    c.country_id,
    c.iso3,
    c.country_name,
    cy.observation_year,
    cy.population_1000,
    cy.growth_rate_pct,
    cy.pop_density_per_km2
FROM country c
JOIN country_year cy ON cy.country_id = c.country_id
WITH READ ONLY;
