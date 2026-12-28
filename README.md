# QuickRoute | Team 3

**Data Management – Database implementation and testing**

QuickRoute is an academic case study of a courier company operating three depots and approximately 40 delivery vans. The proposed centralized data model addresses fragmented records, depot-transfer visibility and delivery-attempt tracking.

## SQL deliverables

| File | Purpose |
| --- | --- |
| [01_build.sql](01_build.sql) | Creates the MySQL database, 12 tables, constraints, nine explicit indexes and 53 simulated sample records. |
| [02_test_queries.sql](02_test_queries.sql) | Runs the five read-only verification queries (Q01–Q05). |

## Setup and verification

1. Open MySQL Workbench and connect to a MySQL 8.4 server.
2. Run `01_build.sql` once in a fresh environment. It creates `quickroute_db` and does not delete an existing database. If that database already exists, use a separate test environment rather than overwriting it.
3. Run `02_test_queries.sql` after the build succeeds.

The queries cover current parcel status and depot, depot-transfer history, delivery-attempt counts and failures, parcel status history, and route assignments. For example, Q03 should return attempts/failures of 2/1, 3/3, 0/0 and 0/0 for parcels 1–4 respectively.

The five separate integrity tests (IT01–IT05) and their expected MySQL errors are documented in Appendix E.3–E.5 of the project report; they are not part of the query script. The proposed three-attempt limit is demonstrated in the website application, not enforced by the SQL build itself.

## Website prototype

[QuickRoute Control Center – Team 3](https://quickroute.team3-hub.workers.dev/)

The website is a separate interactive prototype using simulated demo data. It is not directly connected to the local MySQL database built by these scripts. All example records are fictional and intended for academic demonstration only.
