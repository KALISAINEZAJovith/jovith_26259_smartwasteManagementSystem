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
