# Smart Waste Management System

**Student:** KALISA INEZA Jovith | **ID:** 26259 | **Group:** <A/B/C/D>
**Course:** INSY 8311 – Database Development with PL/SQL | **Instructor:** Eric Maniraguha

## Problem statement
TODO (your own words: who is affected by overflowing bins and inefficient collection, and why it matters).

## Objectives
**Main objective:** TODO

**Specific objectives:**
1. TODO
2. TODO
3. TODO

## Data source
TODO (dataset name, link, licence, size, date collected).

## Innovation
Smart sensors and automated waste collection alerts. Planned tool: TODO (for example a DBMS_SCHEDULER job plus a dashboard).

## Planned tables
BIN, AREA, SENSOR_READING, ALERT, VEHICLE, COLLECTOR, ROUTE, ROUTE_STOP, COLLECTION, DISPOSAL_SITE, MAINTENANCE_TICKET (to be confirmed in Phase II).

## Planned PL/SQL features
TODO (say where each feature is used, e.g. "a trigger blocks a collection record for a bin that is not on the route").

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
TODO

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
TODO (APA, only sources you have actually read).
