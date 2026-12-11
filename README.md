# Smart Waste Management System

**Student:** KALISA INEZA Jovith | **ID:** 26259 | **Group:** C
**Course:** INSY 8311 – Database Development with PL/SQL | **Instructor:** Eric Maniraguha

## Problem statement
Urban and municipal waste operations are affected by overflowing bins, inefficient collection routes, missed pickups, and limited visibility of waste-generation and recycling patterns. These problems can increase collection costs, create public-health risks, pollute the environment, and reduce trust in municipal waste services.

## Objectives
**Main objective:** Develop a normalized Oracle database that records waste and recycling information and supports efficient monitoring, reporting, and management decisions.

**Specific objectives:**
1. Organize country, region, population, waste-collection, source, and recycling data into a 3NF Oracle design.
2. Provide constraints, indexes, views, validation tests, and controlled referential actions that protect data quality.
3. Load and validate at least 500 real records and support join, summary, subquery, and view-based reporting.

## Data source
**Dataset:** `panel_country_year.csv`, containing 2,532 country-year waste and population records collected from the public UN UNSD and UN Population Division sources.

**Format/licence:** CSV data under the United Nations Terms and Conditions of Use for personal, non-commercial use.

**Source:** [UNSD Environmental Indicators](https://unstats.un.org/unsd/envstats/qindicators), [UN World Population Prospects](https://population.un.org/wpp/), and the [source repository](https://github.com/birkaslevente/smart-waste-analytics).

**Size/date:** 295,702 bytes; collected for this project on 2 December 2026.

## Innovation
Smart sensors and automated waste collection alerts are represented by the planned operational process and can be implemented with the Oracle innovation component in [innovation/](innovation/).

**Tool:** A PL/SQL procedure plus `DBMS_SCHEDULER` that reviews recorded waste values, creates alerts for records above a threshold, and stores alert history. The script is in the repository; the scheduler job remains disabled pending review and execution against loaded data.

## Phase 0 - Research and Proposal

**Research log:** [docs/research/research_log.md](docs/research/research_log.md)

**Project proposal:** [docs/proposal/proposal.md](docs/proposal/proposal.md)

## Planned tables
The implemented Phase IV design is the 3NF logical model finalized in the Phase II and Phase IV ERDs: `REGION`, `SUBREGION`, `COUNTRY`, `DATA_SOURCE`, `COUNTRY_YEAR`, `WASTE_COLLECTION`, and `RECYCLING_RECORD`.

## Planned PL/SQL features
PL/SQL will support scheduled waste-threshold alerts, constraint exception testing, bulk-load revalidation, and data-quality reporting. The implementation script is in [innovation/scheduled_waste_monitor.sql](innovation/scheduled_waste_monitor.sql).

## Phase I – Business Process Modeling
**Process:** Bin fill monitoring, alerting and collection dispatch, from sensor readings through dispatch and collection close-out.

**Modeling tool:** diagrams.net (draw.io). Draw and publish the final diagram from your diagrams.net account.

**Diagram link:** [Open in diagrams.net](https://app.diagrams.net/#G1q1CeJ6MwQSAI1woT62gvtFn6VSo6Dhyk#%7B%22pageId%22%3A%229VrguGSogajKzgrDqy8U%22%7D).

**Published-link status:** Google Drive general access is set to **Anyone with the link**. The diagrams.net URL loaded successfully after the sharing change and the file can be opened with the link.

**Supporting explanation:** [business_process_explanation.pdf](docs/business_process/business_process_explanation.pdf) ([editable text version](docs/business_process/business_process_explanation.md)).

**Diagram PDF:** [business_process_diagram.pdf](docs/business_process/business_process_diagram.pdf).

## Phase II – Data Sourcing, Normalization and Logical Design
**Raw data:** [panel_country_year.csv](data/raw/panel_country_year.csv) — 2,532 real country-year records from 2001–2024.

**Dataset card:** [dataset_card.md](data/dataset_card.md)

**Normalization:** [normalization.md](docs/design/normalization.md)

**Logical ERD:** [erd.png](docs/design/erd.png)

**Data dictionary:** [data_dictionary.md](docs/design/data_dictionary.md)

## Phase III – Database (PDB) Creation
**PDB name:** `c_26259_jovith_smartwaste_db`

**PDB admin:** `jovith_admin`

**Oracle tablespaces:** `smartwaste_data`, `smartwaste_idx`, `smartwaste_temp`

**EM Express HTTPS port:** `5559`

**Setup scripts:** [database/setup/](database/setup/)

## Phase IV – Tables, Data Loading and Validation
**Oracle PDB:** `c_26259_jovith_smartwaste_db`

**Final ERD:** [erd.png](docs/design/erd.png) ([editable draw.io source](docs/design/phase4_erd.drawio))

**Data dictionary:** [data_dictionary.md](docs/design/data_dictionary.md)

**DDL scripts:** [database/ddl/](database/ddl/)

**Data staging and loading:** [database/dml/](database/dml/)

**Constraint, referential-action and validation tests:** [database/tests/](database/tests/)

**Join, GROUP BY, subquery and view tests:** [queries/test_queries.sql](queries/test_queries.sql)

**Final submission checklist:** [FINAL_SUBMISSION_CHECKLIST.md](FINAL_SUBMISSION_CHECKLIST.md)

## Phase V – PL/SQL Development

**Design answers:** [plsql/README.md](plsql/README.md)

**Procedures:** [prc_upsert_country_year](plsql/procedures/01_prc_upsert_country_year.sql), [prc_record_waste](plsql/procedures/02_prc_record_waste.sql), [prc_record_recycling](plsql/procedures/03_prc_record_recycling.sql), [prc_delete_country_year](plsql/procedures/04_prc_delete_country_year.sql), and [prc_bulk_create_waste_alerts](plsql/procedures/05_prc_bulk_create_waste_alerts.sql).

**Functions:** Five standalone functions in [plsql/functions/](plsql/functions/) provide source validation, country lookup, per-capita calculation, recycling grade, and alert status.

**Package:** [package specification](plsql/packages/01_pkg_smart_waste_spec.sql) and [package body](plsql/packages/02_pkg_smart_waste_body.sql).

**Explicit cursor/BULK processing:** `prc_bulk_create_waste_alerts` uses an explicit cursor, `BULK COLLECT`, and `FORALL`.

**Window analyses:** Five files in [plsql/analytics/](plsql/analytics/) cover ranking, year-over-year lag, running totals, moving averages, and next-year gap.

**Phase V tests:** [tests/11_phase5_tests.sql](tests/11_phase5_tests.sql)

## Phase VI – Advanced Programming and Auditing

**Triggers and function code:** [plsql/triggers/](plsql/triggers/)

**Holiday and audit objects:** `HOLIDAYS` and `AUDIT_LOG`, with an autonomous audit procedure.

**Triggers:** Simple triggers protect country-year and recycling records; a compound trigger protects waste collection.

**Security:** Separate reader, writer and auditor roles restrict access. SQL lookups use static SQL and bind variables.

**Audit queries:** [queries/audit_queries.sql](queries/audit_queries.sql)

**Testing:** [tests/12_phase6_tests.sql](tests/12_phase6_tests.sql)

**TKPROF evidence:** [trace/](trace/)

**Phase VI report:** [docs/phase6_report.pdf](docs/phase6_report.pdf)

**Live PDB verification:** Oracle 21c PDB `C_26259_JOVITH_SMARTWASTE_DB`, session user `JOVITH_ADMIN`, with AUTOCOMMIT off and zero PL/SQL compile errors. Live audit evidence includes allowed weekend updates and denied weekday updates in `AUDIT_LOG`.

## Phase VII – Documentation, Innovation and Presentation

**Innovation:** [innovation/](innovation/) contains the scheduled waste-monitor procedure and setup documentation.

**Data pipeline:** [docs/pipeline/data_pipeline.png](docs/pipeline/data_pipeline.png)

**Final presentation:** [docs/presentation/C_26259_Jovith_SmartWaste_presentation.pptx](docs/presentation/C_26259_Jovith_SmartWaste_presentation.pptx)

**Challenges:** Sparse and missing UNSD values, inconsistent source encoding, PDB mounting privilege restrictions, and shared-server archive-log limitations made repeated execution and evidence collection difficult. The target PDB is now open and reachable; archive logging remains disabled.

**How they were solved:** Raw data was preserved unchanged, quality counts were recorded, country-year data was normalized to 3NF, scripts were separated by responsibility, and archive-log changes were documented for SYSDBA-only local execution.

**Future work:** Add live sensor ingestion, operational alert acknowledgement, a role-restricted dashboard, automated holiday maintenance, and forecasting models for route and collection planning.

## How to run

1. Connect as SYSDBA directly to `CDB$ROOT` and run [01_create_pdb.sql](database/setup/01_create_pdb.sql) only if the PDB does not already exist. If it exists but is mounted, open it from `CDB$ROOT` with `ALTER PLUGGABLE DATABASE c_26259_jovith_smartwaste_db OPEN;`. Opening and saving the PDB state require the appropriate CDB privileges.
2. Connect as SYSDBA directly to `c_26259_jovith_smartwaste_db`; run [02_create_user.sql](database/setup/02_create_user.sql) and [03_tablespaces.sql](database/setup/03_tablespaces.sql).
3. Connect as SYSDBA directly to `CDB$ROOT` to inspect archive-log mode with [04_archive_log.sql](database/setup/04_archive_log.sql). Do not enable archive logging on a shared lab server.
4. Connect directly to `c_26259_jovith_smartwaste_db` as `jovith_admin` and run [05_verify.sql](database/setup/05_verify.sql).
5. Still connected directly to the PDB as `jovith_admin`, run the DDL scripts [01_create_tables.sql](database/ddl/01_create_tables.sql), [02_constraints.sql](database/ddl/02_constraints.sql), [03_indexes.sql](database/ddl/03_indexes.sql), and [04_views.sql](database/ddl/04_views.sql).
6. Run [05_staging_load.sql](database/dml/05_staging_load.sql), import `data/raw/panel_country_year.csv` with the SQL*Loader control file [panel_country_year.ctl](database/dml/panel_country_year.ctl), then run [06_clean.sql](database/dml/06_clean.sql) and [07_load_tables.sql](database/dml/07_load_tables.sql). These scripts expect a direct connection to the target PDB; they do not switch containers. The bulk-load script temporarily disables the three operational write-protection triggers and re-enables them before validating constraints.
7. Run the innovation script [scheduled_waste_monitor.sql](innovation/scheduled_waste_monitor.sql) before the bulk-alert procedure, then run the PL/SQL procedures, functions, package specification/body, analytics, and trigger scripts in numbered order.
8. Run [tests/11_phase5_tests.sql](tests/11_phase5_tests.sql), [tests/12_phase6_tests.sql](tests/12_phase6_tests.sql), [database/tests/08_constraint_tests.sql](database/tests/08_constraint_tests.sql), [database/tests/09_cascade_tests.sql](database/tests/09_cascade_tests.sql), [database/tests/10_validation.sql](database/tests/10_validation.sql), and [queries/test_queries.sql](queries/test_queries.sql). Valid writes, the DEFAULT write test, CASCADE, SET NULL, and the allowed-write trigger case require an unrestricted day; denied-write tests should run on a restricted day.
9. Enable `JOB_MONITOR_WASTE_THRESHOLD` only after review, then capture PDB-name screenshots and actual test outputs for the live demo.

## Repository structure
```
data/raw/               raw dataset (never edited) + data/dataset_card.md
docs/research/          research_log.md
docs/proposal/          proposal.md
docs/presentation/      slides
docs/business_process/  diagram + explanation
docs/design/            normalization.md, erd.png, data_dictionary.md
database/setup/         Phase III scripts
database/ddl/           Phase IV table scripts
database/dml/           staging, cleaning, loading
database/tests/         constraint, cascade, validation tests
queries/                test queries
screenshots/            evidence (must show your PDB name)
innovation/             innovation documentation
```

## References
United Nations Statistics Division. (n.d.). *UNSD environmental indicators: Waste*. https://unstats.un.org/unsd/envstats/qindicators

United Nations Population Division. (n.d.). *World Population Prospects*. https://population.un.org/wpp/

United Nations. (n.d.). *Terms and conditions of use of United Nations websites*. https://www.un.org/en/about-us/terms-of-use

The [source repository](https://github.com/birkaslevente/smart-waste-analytics) documented and prepared the processed panel used for this coursework dataset. The repository mirrors United Nations indicators and population data.
