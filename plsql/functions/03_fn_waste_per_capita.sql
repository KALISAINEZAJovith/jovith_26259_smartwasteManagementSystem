-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 03_fn_waste_per_capita.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE FUNCTION fn_waste_per_capita(
    p_country_id IN country.country_id%TYPE,
    p_observation_year IN country_year.observation_year%TYPE
) RETURN NUMBER AS
    v_waste_1000t waste_collection.waste_collected_1000t%TYPE;
    v_population_1000 country_year.population_1000%TYPE;
BEGIN
    SELECT wc.waste_collected_1000t,
           cy.population_1000
    INTO v_waste_1000t, v_population_1000
    FROM waste_collection wc
    JOIN country_year cy
      ON cy.country_id = wc.country_id
     AND cy.observation_year = wc.observation_year
    WHERE wc.country_id = p_country_id
      AND wc.observation_year = p_observation_year;

    IF v_waste_1000t IS NULL
       OR v_population_1000 IS NULL
       OR v_population_1000 <= 0 THEN
        RETURN NULL;
    END IF;

    -- 1000 tonnes / 1000 population = kg per person, approximately.
    RETURN ROUND((v_waste_1000t * 1000000) / (v_population_1000 * 1000), 3);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
    WHEN OTHERS THEN
        RETURN NULL;
END fn_waste_per_capita;
/
