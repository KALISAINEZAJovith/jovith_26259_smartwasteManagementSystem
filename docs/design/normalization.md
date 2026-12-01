# Normalization and Logical Field Mapping

## Source and scope

The raw file is `data/raw/panel_country_year.csv`. It contains 2,532 country-year rows, 142 countries, and values from 2001–2024. The raw file remains unedited.

The target design separates geographic dimensions, source metadata, country-year population facts, collected-waste facts, and recycling facts. This design uses at least five related tables and resolves the source and country-year relationships.

## UNF: source-wide country-year rows

UNF is represented by the downloaded panel, with geography and multiple measures repeated in one wide row.

| Country | ISO3 | SubRegion | Region | Year | Population | Waste collected (1000 t) | Recycled % |
|---|---|---|---|---|---:|---:|---:|
| Albania | ALB | Southern Europe | Europe | 2020 | 2871.954 | 1048.000 | 25.895104 |
| Albania | ALB | Southern Europe | Europe | 2021 | 2849.635 | 875.000 | 26.148478 |
| Andorra | AND | Southern Europe | Europe | 2020 | 77.380 | 38.810 | 0.000000 |
| Andorra | AND | Southern Europe | Europe | 2021 | 78.364 | 37.950 | 0.000000 |
| Argentina | ARG | South America | Americas | 2020 | 45191.965 | 19046.8963 | 6.680027 |

UNF contains repeated geography and a combined set of country-year facts. It is not yet a set of 3NF tables.

## 1NF

Each row is changed to one country-year observation, and every atomic cell holds one value. Repeating country names and year measures are not stored in lists or nested structures.

Key for the initial country-year observation: `(CountryID, Year)`.

For example:

| CountryID | ISO3 | Country | SubRegion | Region | Year | Population_1000 | Waste_Collected_1000t | Recycled_Pct |
|---:|---|---|---|---|---:|---:|---:|---:|
| 8 | ALB | Albania | Southern Europe | Europe | 2020 | 2871.954 | 1048.000 | 25.895104 |
| 8 | ALB | Albania | Southern Europe | Europe | 2021 | 2849.635 | 875.000 | 26.148478 |
| 20 | AND | Andorra | Southern Europe | Europe | 2020 | 77.380 | 38.810 | 0.000000 |
| 20 | AND | Andorra | Southern Europe | Europe | 2021 | 78.364 | 37.950 | 0.000000 |
| 32 | ARG | Argentina | South America | Americas | 2020 | 45191.965 | 19046.8963 | 6.680027 |

**Dependency removed for 1NF:** The wide country-year record is reduced to atomic values, but no geography or measure is yet separated.

## 2NF

The composite key `(CountryID, Year)` determines the year-dependent population and waste facts. Country metadata is split because `Country`, `ISO3`, `SubRegion`, and `Region` depend only on `CountryID`, not on `Year`.

### COUNTRY

| CountryID | ISO3 | CountryName | SubRegionName | RegionName |
|---:|---|---|---|---|
| 8 | ALB | Albania | Southern Europe | Europe |
| 20 | AND | Andorra | Southern Europe | Europe |
| 32 | ARG | Argentina | South America | Americas |
| 36 | AUS | Australia | Australia/New Zealand | Oceania |

### COUNTRY_YEAR

| CountryID | Year | Population_1000 | Growth_Rate_Pct | Pop_Density_per_km2 |
|---:|---:|---:|---:|---:|
| 8 | 2020 | 2871.954 | -0.452546 | 104.823 |
| 8 | 2021 | 2849.635 | -0.777136 | 104.009 |
| 20 | 2020 | 77.380 | 1.184716 | 164.638 |
| 32 | 2020 | 45191.965 | 0.485842 | 16.187 |
| 36 | 2020 | 25743.791 | 1.024526 | 3.351 |

**Dependency removed for 2NF:** Country and region names move to country/geography tables because they depend only on `CountryID`, while population and derived year metrics remain with `(CountryID, Year)`.

## 3NF

The remaining transitive dependencies are geography and source metadata.

- `RegionName` depends on `SubRegionName`, while `SubRegionName` also depends on `RegionName` in the raw row; separate `REGION`, `SUBREGION`, and `COUNTRY`.
- Source codes `E`, `O`, and `U` are separated into `DATA_SOURCE` metadata.
- Waste and recycling are separate fact tables because coverage and source are sparse and may differ by year.
- `Waste_kg_per_capita` is derived from waste and population and is not stored as base data.

### REGION

| RegionID | RegionName |
|---:|---|
| 1 | Europe |
| 2 | Americas |
| 3 | Oceania |
| 4 | Africa |
| 5 | Asia |

### SUBREGION

| SubRegionID | RegionID | SubRegionName |
|---:|---:|---|
| 1 | 1 | Southern Europe |
| 2 | 2 | South America |
| 3 | 3 | Australia/New Zealand |

### COUNTRY

| CountryID | SubRegionID | ISO3 | CountryName |
|---:|---:|---|---|
| 8 | 1 | ALB | Albania |
| 20 | 1 | AND | Andorra |
| 32 | 2 | ARG | Argentina |

### DATA_SOURCE

| SourceID | SourceCode | SourceName |
|---:|---|---|
| 1 | E | Eurostat |
| 2 | O | OECD |
| 3 | U | UNSD estimate or questionnaire response |

### COUNTRY_YEAR

| CountryID | Year | Population_1000 | Growth_Rate_Pct | Pop_Density_per_km2 |
|---:|---:|---:|---:|---:|
| 8 | 2020 | 2871.954 | -0.452546 | 104.823 |
| 20 | 2020 | 77.380 | 1.184716 | 164.638 |
| 32 | 2020 | 45191.965 | 0.485842 | 16.187 |

### WASTE_COLLECTION

| CountryID | Year | SourceID | WasteCollected1000t |
|---:|---:|---:|---:|
| 8 | 2020 | 1 | 1048.000 |
| 20 | 2020 | 3 | 38.810 |
| 32 | 2020 | 2 | 19046.8963 |

### RECYCLING_RECORD

| CountryID | Year | SourceID | RecycledPct |
|---:|---:|---:|---:|
| 8 | 2020 | 1 | 25.895104 |
| 20 | 2020 | 3 | 0.000000 |
| 32 | 2020 | 3 | 6.680027 |

**Dependency removed for 3NF:** Region, subregion, country, and source descriptions are stored once. Population and waste measures remain in fact tables, and no fact depends on a non-key geographic or source attribute.

## Raw-field mapping and cleaning checklist

| Raw field | Target table.column | Action/type conversion |
|---|---|---|
| `CountryID` | `COUNTRY.country_id` | Required; convert text to integer. Validate as positive. |
| `ISO3` | `COUNTRY.iso3` | Required; convert text to trimmed uppercase; validate three characters. |
| `Country` | `COUNTRY.country_name` | Required; preserve text; investigate replacement-character encoding before any name cleanup. |
| `SubRegion` | `SUBREGION.subregion_name` | Required; create or retrieve subregion. |
| `Region` | `REGION.region_name` | Required; create or retrieve region. |
| `Year` | `COUNTRY_YEAR.year` / waste/recycling year | Convert text to integer; validate 2001–2024. |
| `Source_Collected` | `DATA_SOURCE.source_code`; `WASTE_COLLECTION.source_id` | Map E, O, U to source rows. Preserve null as no-source relationship. |
| `Source_Recycled` | `DATA_SOURCE.source_code`; `RECYCLING_RECORD.source_id` | Map E, O, U to source rows. Preserve null as no-source relationship. |
| `Waste_Collected_1000t` | `WASTE_COLLECTION.waste_collected_1000t` | Convert text to decimal; reject negative values; preserve nulls. |
| `Recycled_Pct` | `RECYCLING_RECORD.recycled_pct` | Convert text to decimal; flag values outside 0–100; preserve nulls. |
| `Population_1000` | `COUNTRY_YEAR.population_1000` | Convert text to decimal. |
| `Growth_Rate_Pct` | `COUNTRY_YEAR.growth_rate_pct` | Convert text to decimal. |
| `Pop_Density_per_km2` | `COUNTRY_YEAR.pop_density_per_km2` | Convert text to decimal. |
| `Waste_kg_per_capita` | Dropped from base facts | Derived measure; recompute from waste and population during Phase IV if required. |

