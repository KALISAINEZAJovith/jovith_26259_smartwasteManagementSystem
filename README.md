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

**Planned tool:** A PL/SQL procedure plus `DBMS_SCHEDULER` that reviews recorded waste values, creates alerts for records above an approved threshold, and stores alert history. It is currently delivered as executable SQL because the target PDB requires a SYSDBA to open.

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

## Repository structure
```
data/raw/               raw dataset (never edited) + data/dataset_card.md
docs/research/          research_log.md
docs/proposal/          proposal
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
