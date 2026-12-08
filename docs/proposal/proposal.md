# Project Proposal: Smart Waste Management System

**Student:** KALISA INEZA Jovith  
**Student ID:** 26259  
**Group:** C  
**Course:** INSY 8311 - Database Development with PL/SQL  
**Instructor:** Eric Maniraguha

## 1. Background

Municipal waste services need dependable information about waste generation, collection, and recycling to monitor service patterns and support planning. The proposed operational process uses smart-bin readings to identify bins requiring service, route alerts to dispatchers, and retain collection outcomes. This project focuses on the database foundation and a limited Oracle alerting innovation.

## 2. Problem statement

Waste-service managers need consistent, queryable information to compare waste collection and recycling across places and years. A wide source file repeats geographic and source details alongside sparse measures, making validation and reporting harder. Without a normalized data model, duplicate facts, inconsistent source labels, and missing values can undermine analysis.

The project addresses this data-management problem by organizing country, geography, population, waste, recycling, and source data in a normalized Oracle schema. The smart-bin process provides the intended operational context; the current dataset itself contains historical country-year aggregates rather than live bin telemetry.

## 3. Aim and objectives

**Aim:** Develop a normalized Oracle database that records waste and recycling information and supports data-quality checks, monitoring, reporting, and management decisions.

**Specific objectives:**

1. Normalize country, region, subregion, source, population, waste, and recycling information into related tables.
2. Load and validate at least 500 country-year records from the selected public-source dataset.
3. Use named keys, constraints, indexes, views, and controlled referential actions to protect data quality and support reporting.
4. Develop PL/SQL procedures, functions, a package, triggers, and analytic queries for data management and review.
5. Demonstrate a threshold-alert procedure and scheduled-job configuration using the loaded waste facts.
6. Document database setup, tests, security controls, limitations, and evidence needed to reproduce the work.

## 4. Proposed solution

The solution uses Oracle tables for `REGION`, `SUBREGION`, `COUNTRY`, `DATA_SOURCE`, `COUNTRY_YEAR`, `WASTE_COLLECTION`, and `RECYCLING_RECORD`. A staging table preserves imported source text for cleaning and validation before normalized loading.

PL/SQL procedures support country-year, waste, and recycling writes, deletion demonstrations, and bulk alert creation. Functions support source validation, lookups, derived reporting, and restricted-day checks. Triggers enforce the specified write restrictions and record audit outcomes. Views and analytic SQL support country, year, and region reporting.

The Phase VII innovation adds a `WASTE_ALERT` table, a threshold-monitoring procedure, and a disabled-by-default `DBMS_SCHEDULER` job. An administrator should review the threshold, PDB, privileges, and job configuration before enabling it.

## 5. Scope and exclusions

**Included:**

- Historical country-year waste, recycling, population, and geography data.
- Oracle schema creation, staging, cleaning, loading, validation, and reporting.
- PL/SQL procedures, functions, package, triggers, audit objects, and tests.
- A threshold alert demonstration based on waste facts already loaded in Oracle.
- Documentation and presentation of the proposed sensor-to-dispatch business process.

**Not implemented in this coursework database:**

- Live sensor ingestion or a sensor/device registry.
- Bin-level coordinates, route optimization, driver or vehicle assignment, or a resident-facing application.
- Production deployment, live municipal integrations, or operational service-level guarantees.

These are future-work items, not current database capabilities.

## 6. Data source and handling

The project uses `panel_country_year.csv`, a processed panel whose project dataset card reports 2,532 records, 142 countries, and observations from 2001 through 2024. Its provenance references UNSD environmental indicators, UN World Population Prospects, and the source repository. Use is limited to the academic purpose described in the dataset card and the applicable United Nations terms.

The raw CSV is retained unchanged. Staging and cleaning steps trim text, normalize blanks, remove duplicate country-year rows if present, and flag invalid recycling percentages. Missing measures remain null rather than being represented as zero. Source-specific encoding corrections are applied only in staging and are documented.

## 7. Method and evaluation

1. Review the source data and document provenance, quality findings, and field mappings.
2. Normalize the logical model and document keys, relationships, and Oracle data types.
3. Create and configure the Oracle PDB, tablespaces, user, and schema.
4. Stage, clean, load, and validate the dataset.
5. Implement PL/SQL, triggers, audit controls, views, and analytic queries.
6. Run constraint, referential-action, functional, security, and reporting tests.
7. Capture actual Oracle execution results and trace evidence; do not treat prepared scripts as proof of successful execution.

Evaluation is based on successful deployment, correct record counts and relationships, enabled and validated constraints, expected test outcomes, valid PL/SQL objects, query results, and reproducible evidence.

## 8. Expected deliverables

- Research log and project documentation.
- Dataset card, normalization and field-mapping notes, ERD, and data dictionary.
- PDB setup, DDL, staging, cleaning, loading, and validation scripts.
- PL/SQL source and tests for database procedures, functions, package, triggers, and analytics.
- Oracle-based threshold-alert innovation, pipeline diagram, final presentation, and execution evidence.

## 9. Risks and constraints

- Sparse source data limits year-to-year comparisons and must not be interpreted as zero activity.
- Source-name encoding artifacts can affect display names and require careful, documented staging treatment.
- PDB creation, opening, tablespace operations, and archive-log changes require appropriate Oracle privileges. Archive logging must not be enabled on a shared lab server without authorization.
- The historical national-level dataset is not a substitute for live municipal sensor or dispatch data.

## References

United Nations Statistics Division. (n.d.). *UNSD environmental indicators: Waste*. https://unstats.un.org/unsd/envstats/qindicators

United Nations Population Division. (n.d.). *World Population Prospects*. https://population.un.org/wpp/

United Nations. (n.d.). *Terms and conditions of use of United Nations websites*. https://www.un.org/en/about-us/terms-of-use

`birkaslevente`. (n.d.). *Smart waste analytics source repository*. https://github.com/birkaslevente/smart-waste-analytics
