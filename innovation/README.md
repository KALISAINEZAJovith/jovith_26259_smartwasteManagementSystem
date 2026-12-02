# Planned Innovation - Scheduled Waste Threshold Alerts

The innovation uses an Oracle procedure and `DBMS_SCHEDULER` job to monitor waste-collection facts and create controlled alert records.

## How it works

1. `monitor_waste_threshold` receives a threshold in thousands of tonnes and an optional year.
2. The procedure reads `WASTE_COLLECTION`.
3. It creates an open `WASTE_ALERT` only when the waste value meets or exceeds the threshold and no open alert already exists for that country-year.
4. The scheduled job can run daily after it is enabled by the database administrator.
5. A management query can group alerts by country, year, status, or threshold.

## Initial configuration

- Default threshold: 10,000 thousand tonnes
- Initial schedule: 06:00 daily
- Initial job state: disabled so the administrator can inspect and enable it

## Oracle script

Run [scheduled_waste_monitor.sql](scheduled_waste_monitor.sql) after the Phase IV tables are loaded.
