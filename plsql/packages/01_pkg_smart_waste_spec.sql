-- ============================================================
-- Name    : KALISA INEZA Jovith
-- Student : 26259
-- Group   : C
-- Project : Smart Waste Management System
-- Script  : 01_pkg_smart_waste_spec.sql
-- Phase   : V
-- ============================================================

CREATE OR REPLACE PACKAGE pkg_smart_waste AS
    PROCEDURE prc_record_waste(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE,
        p_source_code IN VARCHAR2,
        p_waste_1000t IN OUT waste_collection.waste_collected_1000t%TYPE,
        p_result OUT VARCHAR2
    );

    FUNCTION fn_waste_per_capita(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE
    ) RETURN NUMBER;

    FUNCTION fn_recycling_grade(
        p_recycled_pct IN recycling_record.recycled_pct%TYPE
    ) RETURN VARCHAR2;

    PROCEDURE prc_record_recycling(
        p_country_id IN country.country_id%TYPE,
        p_observation_year IN country_year.observation_year%TYPE,
        p_source_code IN VARCHAR2,
        p_recycled_pct IN recycling_record.recycled_pct%TYPE,
        p_result OUT VARCHAR2
    );
END pkg_smart_waste;
/
