# Research Log

## Project

**Smart Waste Management System**  
**Student:** KALISA INEZA Jovith | **ID:** 26259 | **Group:** C

This log records the research basis for the project proposal and database design. It summarizes the sources and dataset provenance documented in the project; a separate browser history or source-by-source access log was not retained.

## Research question

How can a normalized Oracle database organize country-level waste, recycling, population, and geographic data so that it supports reliable monitoring and management reporting for waste services?

## Sources reviewed

| Source | Relevance to the project |
|---|---|
| [UNSD Environmental Indicators](https://unstats.un.org/unsd/envstats/qindicators) | Public environmental and waste indicator context and source provenance. |
| [UN World Population Prospects](https://population.un.org/wpp/) | Population, growth, and density context used with the waste observations. |
| [United Nations Terms and Conditions of Use](https://www.un.org/en/about-us/terms-of-use) | Use and redistribution considerations recorded for the academic dataset. |
| [Smart Waste Analytics source repository](https://github.com/birkaslevente/smart-waste-analytics) | Provenance of the processed country-year panel used for this project. |
| [World Bank: What a Waste 2.0](https://datatopics.worldbank.org/what-a-waste/) | Global waste-generation and recycling context, including the need for consistent monitoring and planning indicators. |
| [UNEP Global Waste Management Outlook](https://www.unep.org/resources/global-waste-management-outlook-2024) | Waste-management system challenges and management priorities, used to justify monitoring and reporting functions. |
| [Oracle Database 2 Day + DBA](https://docs.oracle.com/en/database/oracle/oracle-database/21/dbpta/) | Oracle database administration, PDB, tablespace, privilege and trace concepts used in the implementation. |

The project dataset card records the raw CSV mirror and its provenance links, the reported collection date, and the terms under which the data is used. The repository does not claim a separate license for the source-repository mirror.

## Dataset findings

The selected file is `data/raw/panel_country_year.csv`. It contains 2,532 country-year records for 142 countries over 2001–2024. The record count, distinct country count, and year range were checked against the CSV in the project workspace. Detailed missing-value and quality counts below are those reported in the [dataset card](../../data/dataset_card.md).

- Waste and recycling observations are sparse; missing measures and missing source codes must remain distinguishable from measured zero values.
- The dataset card reports five recycling percentages outside the 0–100 range and no negative waste-collection values.
- Country names include encoding artifacts in the source mirror. The raw file is preserved unchanged; any normalized display-name corrections are applied in the staging/cleaning process and should be traceable.
- Population metrics accompany country-year observations and should not be duplicated in country-level dimension records.
- `Waste_kg_per_capita` is derived and is not retained as a base fact in the normalized model.

## Design implications

The source panel combines geography, source information, population, waste, and recycling in a wide row. The design separates these facts into `REGION`, `SUBREGION`, `COUNTRY`, `DATA_SOURCE`, `COUNTRY_YEAR`, `WASTE_COLLECTION`, and `RECYCLING_RECORD`. Country-year keys preserve the annual observation grain; separate fact tables allow waste and recycling to have independent source codes and missing values.

The proposal describes a smart-bin monitoring and collection-dispatch process as the operational motivation. The current database dataset is historical, country-level data; it does not contain live sensor readings, bin locations, routes, or crew assignments. The Oracle innovation monitors loaded waste facts and creates threshold alerts. It is not presented as a deployed sensor integration.

## Evidence and limitations

- Dataset identity, size, reported quality counts, and source links are recorded in [dataset_card.md](../../data/dataset_card.md).
- Normalization and raw-field mapping are recorded in [normalization.md](../design/normalization.md).
- The logical and Oracle data dictionary is recorded in [data_dictionary.md](../design/data_dictionary.md).
- The raw source is an academic-use dataset. No claim is made that the data is suitable for real operational dispatch or commercial use.
- PDB access and Oracle execution require appropriate local database privileges. Successful deployment and runtime results must be supported by database output or screenshots rather than inferred from the scripts.

## References

United Nations Statistics Division. (n.d.). *UNSD environmental indicators: Waste*. https://unstats.un.org/unsd/envstats/qindicators

United Nations Population Division. (n.d.). *World Population Prospects*. https://population.un.org/wpp/

United Nations. (n.d.). *Terms and conditions of use of United Nations websites*. https://www.un.org/en/about-us/terms-of-use

`birkaslevente`. (n.d.). *Smart waste analytics source repository*. https://github.com/birkaslevente/smart-waste-analytics
