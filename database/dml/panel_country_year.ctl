OPTIONS(SKIP=1)
LOAD DATA
INFILE 'C:\Users\PANDA STUDIO\Documents\Pl sql\FINAL EXAM\jovith_26259_smartWaste\data\raw\panel_country_year.csv'
REPLACE
INTO TABLE stg_panel_country_year
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    country_id,
    iso3,
    country_name,
    subregion_name,
    region_name,
    observation_year,
    source_collected,
    source_recycled,
    waste_collected,
    recycled_pct,
    population_1000,
    growth_rate_pct,
    pop_density,
    waste_kg_per_capita
)
