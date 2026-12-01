# Dataset Card

## Identity

- **Dataset file:** `data/raw/panel_country_year.csv`
- **Format:** CSV, comma-separated, UTF-8 text with replacement characters visible for a few source country names
- **Raw file size:** 295,702 bytes
- **Record count:** 2,532 country-year records
- **Countries represented:** 142
- **Period:** 2001–2024
- **One record represents:** One country and one year, with waste collection and recycling values where reported, plus population and geographic context.
- **Downloaded/collected:** 2 December 2026
- **Primary sources:** United Nations Statistics Division (UNSD) Environmental Indicators and UN Population Division

## Source links

- UNSD Environment Statistics, Waste indicators: https://unstats.un.org/unsd/envstats/qindicators
- UN World Population Prospects: https://population.un.org/wpp/
- Raw source bundle and provenance in the source repository:
  https://github.com/birkaslevente/smart-waste-analytics
- The raw CSV mirror used for this project:
  https://raw.githubusercontent.com/birkaslevente/smart-waste-analytics/main/team2_waste_data/processed/panel_country_year.csv

UNSD states that waste statistics are compiled from national statistical offices and comparable OECD/Eurostat data and that sparse or incomplete country-year coverage should be expected. The UN Population Division supplies the population, growth, and density fields.

## Licence and use

The original UNSD and UN Population Division materials are official United Nations public-information sources. Use is subject to the UN Terms and Conditions of Use:
https://www.un.org/en/about-us/terms-of-use

The Terms allow personal and non-commercial use and note that no commercial right or guarantee of accuracy is granted. This coursework dataset is used only for academic database-design work. The GitHub repository does not declare a separate repository license, so no commercial license or redistribution right is claimed.

## Personal data

The file contains no personal names, phone numbers, email addresses, national identity numbers, or resident-level records. No anonymisation was necessary. Country and region names are public aggregate attributes.

## Data quality report

No values were changed in the raw file.

| Check | Result |
|---|---:|
| Data rows | 2,532 |
| Duplicate country-year rows | 0 |
| Distinct countries | 142 |
| Years | 2001–2024 |
| Missing `Source_Collected` | 44 |
| Missing `Source_Recycled` | 405 |
| Missing `Waste_Collected_1000t` | 476 |
| Missing `Recycled_Pct` | 1,045 |
| Missing `Waste_kg_per_capita` | 476 |
| Negative waste-collected values | 0 |
| Recycled percentages outside 0–100 | 5 |
| `Population_1000` missing | 0 |
| `Growth_Rate_Pct` missing | 0 |
| `Pop_Density_per_km2` missing | 0 |

Source-code counts for `Source_Collected`: U = 1,457, E = 802, O = 229. Source-code counts for `Source_Recycled`: U = 1,132, E = 820, O = 175.

Several country names contain replacement characters, for example characters shown as `�`, because the mirror's text encoding has been interpreted inconsistently. This is a source-quality issue and must not be silently corrected while loading the raw file.

## Known issues

- Waste and recycling values are sparse and were not reported in every country-year.
- A value of `Source_Collected` or `Source_Recycled` does not guarantee that the numeric measure is present.
- `Waste_kg_per_capita` is a derived value and should be recomputed or treated as derived data in later phases.
- Five recycling percentages are outside the expected 0–100 range.
- Country names and ISO codes may use historical or special naming conventions.

