# Phase I - Business Process Modeling

## Selected business process

**Bin fill monitoring, alerting and collection dispatch** covers the operational cycle from a smart bin reporting its fill level to a collection crew recording the outcome. Its purpose is to detect bins that need service, direct collection work to them, and maintain reliable service history. It addresses missed or late collections, overflowing bins, avoidable collection trips, environmental pollution, and associated public-health risks. The intended outcome is timely collection, current bin-status information, traceable alerts and collection records, and data that supports operational planning.

This is a proposed process model for the Smart Waste Management System. The municipality's operations team must set the actual fullness threshold, sensor-validation rules, escalation times, and record-retention period.

## Actors and responsibilities

| Actor | Responsibility |
|---|---|
| Smart-bin sensor | Measures the bin's fill level and reports the bin identifier, measurement time, level, and available device-health information. |
| Smart Waste Management System | Receives and validates readings; checks bin and threshold information; records readings, updates the latest bin status, raises and routes alerts, and maintains route and collection history. |
| Waste dispatcher / route planner | Reviews actionable alerts, checks bin locations and available crews/vehicles, groups work into routes, assigns resources, and handles exceptions. |
| Collection crew / driver | Retrieves the assigned route, visits the listed bins, records collection results or access/service problems, and reports any follow-up need. |
| Waste operations supervisor / municipal manager | Reviews operational summaries such as open alerts, missed or completed collections, and recurring high-fill locations; uses the information for staffing, service-level, and route decisions. |

The sensor is a device/system actor rather than an employee. Residents benefit from the service but are not included as an operational actor because resident reporting is not part of the stated project scope.

## Data-generating activities

The labels below can also be used on diagram activities: **C** = create, **R** = retrieve/consult, **U** = update, **A** = archive. The process does not normally hard-delete operational history.

| Activity | Data operation | Information created, consulted, or changed |
|---|---|---|
| Receive and validate sensor reading | **C, R, U** | Create a sensor-reading record (bin, time, fill level, device health); retrieve the bin's configured threshold and prior status; update the bin's latest level and last-reported time. An invalid or stale reading is flagged rather than treated as a full-bin alert. |
| Evaluate fill threshold | **R** | Compare the validated reading with the configured bin/service threshold and consult existing open alerts to avoid duplicate dispatch work. |
| Raise and notify on a full-bin alert | **C, R, U** | Create an alert with the bin, time, observed level, and status; consult the location and alert history; update the alert when it is acknowledged or routed. |
| Review alerts and plan/assign a route | **R, C, U** | Retrieve alert priority, bin location, open work, and crew/vehicle availability; create or update a route and its stops; record crew and vehicle assignments and alert status. |
| Record collection outcome | **R, C, U** | Retrieve the assigned route; create a collection record with time, crew, bin, and outcome; update the bin's post-service status and the alert. If collection fails, retain the reason and leave or return the work to an open/follow-up state. |
| Review and retain operational history | **R, A** | Managers retrieve summaries for operations decisions. Archive eligible closed records under the approved retention policy; do not hard-delete readings or collection history as part of the normal cycle. |

These are logical data operations, not a claim that the project's database tables or automated sensor integration have already been implemented. The final table mapping should be checked against the later database-design phases.

## One-page process explanation

The process begins when a smart-bin sensor periodically sends a reading to the Smart Waste Management System. The reading identifies the bin and reports its measured fill level and measurement time; device-health information may also be included when available. The system retrieves the bin's configured service threshold and previous status, validates the incoming reading, creates a sensor-reading record, and updates the bin's latest reported level and timestamp. A reading that fails validation is flagged for investigation rather than used to dispatch a collection.

For a valid reading, the system compares the level with the configured threshold and checks for existing open work. If the bin is below the threshold, the system records the reading and returns to monitoring. If the threshold is met and collection is needed, the system creates an alert and sends its identifier, bin location, reported level, and priority to the waste dispatcher. This keeps the decision traceable and gives the dispatcher enough information to plan work.

The dispatcher reviews the alert and consults bin locations, other open alerts, route information, and available crews and vehicles. The dispatcher groups suitable stops into a route, records or updates the route and assignments, and releases the work to the selected collection crew. The crew retrieves the route, visits the assigned bins, and reports whether each collection was completed. On success, the system creates a collection record, updates the bin's post-service status, and closes the alert. If the crew cannot service a bin, it records the reason and leaves the alert open or returns it for follow-up, so an unsuccessful visit is not mistaken for completed work.

The system retains readings, alerts, routes, and collection outcomes as operational history. Eligible closed records may be archived under the organization's retention policy; routine hard deletion is outside this process. The operations supervisor or municipal manager consults summaries of open work, completed and failed collections, and recurring high-fill locations. These records support day-to-day dispatch as well as management decisions about route efficiency, staffing, sensor maintenance, and service performance. The process therefore connects sensor-generated information to human scheduling and field work, then returns the outcome to the system so the next monitoring and planning decisions use current, auditable information.

## Diagram drawing checklist

Draw the process yourself in diagrams.net (draw.io), using swimlanes for **Sensor**, **Smart Waste Management System**, **Dispatcher / Route Planner**, **Collection Crew**, and **Supervisor / Manager**. Show a start event, a monitoring-cycle end for readings below threshold, and a collection/follow-up end for dispatched work. Include decision gateways for reading validity, threshold reached, and collection success, with both outcomes shown. Use sequence arrows within the process and message/information arrows between actors. Mark the data-touching activities with the C/R/U/A labels above. Use the actual configured threshold as a named rule, not an invented numeric value. Export the diagram PDF to `docs/business_process/business_process_diagram.pdf`, publish it with link-view access, and test that link in a private browser window.
