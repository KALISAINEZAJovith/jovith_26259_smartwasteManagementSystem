# Logical Data Dictionary

No Oracle data types or sizes are used here. Types describe logical values only.

## REGION

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `region_id` | System identifier for a major geographic region | Identifier/whole number | Yes | Yes |
| `region_name` | Official region name | Text | Yes | Yes |

## SUBREGION

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `subregion_id` | System identifier for a UN subregion | Identifier/whole number | Yes | Yes |
| `region_id` | Region containing this subregion | Foreign key to `REGION.region_id` | Yes | No |
| `subregion_name` | Subregion name | Text | Yes | Yes |

## COUNTRY

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `country_id` | UNSD M49 country identifier | Identifier/whole number | Yes | Yes |
| `subregion_id` | Subregion containing the country | Foreign key to `SUBREGION.subregion_id` | Yes | No |
| `iso3` | Three-character ISO country code | Text | Yes | Yes |
| `country_name` | Country or area name | Text | Yes | Yes |

## DATA_SOURCE

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `source_id` | System identifier for a source code | Identifier/whole number | Yes | Yes |
| `source_code` | Raw source code (`E`, `O`, or `U`) | Text code | Yes | Yes |
| `source_name` | Human-readable source description | Text | Yes | Yes |

## COUNTRY_YEAR

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `country_id` | Country for the observation | Foreign key to `COUNTRY.country_id` | Yes | Composite |
| `year` | Calendar year | Year/whole number | Yes | Composite |
| `population_1000` | Population in thousands | Decimal | Yes | No |
| `growth_rate_pct` | Annual population growth rate in percent | Decimal | Yes | No |
| `pop_density_per_km2` | Population per square kilometre | Decimal | Yes | No |

The primary key is `(country_id, year)`.

## WASTE_COLLECTION

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `country_id` | Country for the waste observation | Foreign key to `COUNTRY.country_id` | Yes | Composite |
| `year` | Observation year | Year/whole number | Yes | Composite |
| `source_id` | Source for the collection value | Foreign key to `DATA_SOURCE.source_id` | No | Composite |
| `waste_collected_1000t` | Municipal waste collected in thousands of tonnes | Decimal | No | No |

The primary key is `(country_id, year)`. `source_id` and `waste_collected_1000t` are optional because 476 waste values and 44 collection-source codes are missing or not reported.

## RECYCLING_RECORD

| Column | Meaning | Logical type | Required | Unique |
|---|---|---|---|---|
| `country_id` | Country for the recycling observation | Foreign key to `COUNTRY.country_id` | Yes | Composite |
| `year` | Observation year | Year/whole number | Yes | Composite |
| `source_id` | Source for the recycling value | Foreign key to `DATA_SOURCE.source_id` | No | Composite |
| `recycled_pct` | Percentage of collected municipal waste recycled | Decimal | No | No |

The primary key is `(country_id, year)`. The recycling value is optional because 1,045 values are missing. Values outside 0–100 must be flagged during cleaning rather than automatically rejected.

## Relationships

- One `REGION` contains one or more `SUBREGION` rows.
- One `SUBREGION` contains one or more `COUNTRY` rows.
- One `COUNTRY` has zero or more `COUNTRY_YEAR` rows.
- One `COUNTRY_YEAR` can have zero or one `WASTE_COLLECTION` row.
- One `COUNTRY_YEAR` can have zero or one `RECYCLING_RECORD` row.
- One `DATA_SOURCE` can produce zero or more waste and recycling records.

## Phase IV Oracle table design justification

### Table purposes and normalization

| Table | Purpose | 3NF justification |
|---|---|---|
| `REGION` | Stores each UN major region once | `region_name` is one fact and every non-key column depends on `region_id` |
| `SUBREGION` | Stores the region/subregion hierarchy | `region_id` and `subregion_name` depend on `subregion_id`; no region details are repeated |
| `COUNTRY` | Stores one row per country or area | ISO and country attributes depend on `country_id`, not on reporting year |
| `DATA_SOURCE` | Normalizes source codes E, O and U | Source descriptions are removed from fact tables |
| `COUNTRY_YEAR` | Stores population facts for country-year combinations | Composite key determines population and density facts only |
| `WASTE_COLLECTION` | Stores sparse annual municipal waste values | Repeating source and waste facts depend on country/year; source is a separate foreign key |
| `RECYCLING_RECORD` | Stores sparse annual recycling percentages | Repeating source and recycling facts depend on country/year |

### Oracle data dictionary

| Table | Column | Oracle type | Null | Constraint | Why / description |
|---|---|---|---|---|---|
| REGION | region_id | NUMBER(10) | No | PK, identity assigned by load | Surrogate key; stable link for geography |
| REGION | region_name | VARCHAR2(100) | No | PK-linked unique via UQ_REGION_NAME | Human-readable major region; no duplicate region names |
| SUBREGION | subregion_id | NUMBER(10) | No | PK | Surrogate key for subregion |
| SUBREGION | region_id | NUMBER(10) | No | FK NO ACTION | Parent region; prevents unlinked subregions |
| SUBREGION | subregion_name | VARCHAR2(150) | No | UNIQUE with region_id | Readable subregion name |
| COUNTRY | country_id | NUMBER(10) | No | PK | UNSD M49 natural identifier retained as primary key |
| COUNTRY | subregion_id | NUMBER(10) | No | FK NO ACTION | Country belongs to exactly one subregion |
| COUNTRY | iso3 | VARCHAR2(3) | No | UNIQUE; NOT NULL | Standard three-letter country code |
| COUNTRY | country_name | VARCHAR2(150) | No | NOT NULL | Public country or area name |
| DATA_SOURCE | source_id | NUMBER(10) | No | PK | Surrogate source key |
| DATA_SOURCE | source_code | VARCHAR2(3) | No | UNIQUE, CHECK E/O/U | Raw source code is stable and limited |
| DATA_SOURCE | source_name | VARCHAR2(100) | No | NOT NULL | Human-readable source |
| COUNTRY_YEAR | country_id | NUMBER(10) | No | Composite PK, FK NO ACTION | Country side of country-year key |
| COUNTRY_YEAR | observation_year | NUMBER(4) | No | Composite PK, CHECK 2001–2024 | Reporting year |
| COUNTRY_YEAR | population_1000 | NUMBER(18,3) | No | NOT NULL | Population in thousands |
| COUNTRY_YEAR | growth_rate_pct | NUMBER(8,6) | No | NOT NULL | Annual population growth percentage |
| COUNTRY_YEAR | pop_density_per_km2 | NUMBER(12,3) | No | NOT NULL | Population density |
| WASTE_COLLECTION | country_id | NUMBER(10) | No | Composite PK, FK CASCADE | Country side of waste fact |
| WASTE_COLLECTION | observation_year | NUMBER(4) | No | Composite PK, FK CASCADE | Year side of waste fact |
| WASTE_COLLECTION | source_id | NUMBER(10) | Yes | FK SET NULL, DEFAULT 3 | Optional source; 3 = UNSD fallback |
| WASTE_COLLECTION | waste_collected_1000t | NUMBER(18,4) | Yes | CHECK >= 0 | Waste in thousands of tonnes; missing remains NULL |
| RECYCLING_RECORD | country_id | NUMBER(10) | No | Composite PK, FK CASCADE | Country side of recycling fact |
| RECYCLING_RECORD | observation_year | NUMBER(4) | No | Composite PK, FK CASCADE | Year side of recycling fact |
| RECYCLING_RECORD | source_id | NUMBER(10) | Yes | FK SET NULL, DEFAULT 3 | Optional source; 3 = UNSD fallback |
| RECYCLING_RECORD | recycled_pct | NUMBER(8,6) | Yes | CHECK 0–100 | Recycling percentage; invalid values become NULL |

### Foreign-key decision table

| Foreign key | Child | Parent | Rule | Why |
|---|---|---|---|---|
| `fk_subregion_region` | SUBREGION | REGION | NO ACTION | A subregion cannot remain when its region is deleted; regional history must remain controlled |
| `fk_country_subregion` | COUNTRY | SUBREGION | NO ACTION | Countries should not lose geographic membership accidentally |
| `fk_countryyear_country` | COUNTRY_YEAR | COUNTRY | NO ACTION | Country population history must not be lost by deletion |
| `fk_waste_countryyear` | WASTE_COLLECTION | COUNTRY_YEAR | ON DELETE CASCADE | Waste facts are wholly dependent on their country-year observation |
| `fk_waste_source` | WASTE_COLLECTION | DATA_SOURCE | ON DELETE SET NULL | A source may be removed without deleting validated waste facts |
| `fk_recycling_countryyear` | RECYCLING_RECORD | COUNTRY_YEAR | ON DELETE CASCADE | Recycling facts are wholly dependent on their country-year observation |
| `fk_recycling_source` | RECYCLING_RECORD | DATA_SOURCE | ON DELETE SET NULL | A source may be removed without deleting recycling facts |

Oracle does not support `ON UPDATE CASCADE`. Primary-key and natural identifier updates are prevented or handled through a reviewed data migration: insert the replacement key, migrate all children, validate references, and delete the old key in one transaction.
