# Phase V - PL/SQL Design Answers

## 1. Business problems and database placement

- `PRC_UPSERT_COUNTRY_YEAR` records population facts for a country-year; placing it in the database prevents different applications from bypassing year, country, and NOT-NULL rules.
- `PRC_RECORD_WASTE` records municipal waste and source data atomically.
- `PRC_RECORD_RECYCLING` records recycling percentage and source data atomically.
- `PRC_BULK_CREATE_WASTE_ALERTS` processes many country-year waste observations at once and creates alert records for a threshold.
- `PRC_DELETE_COUNTRY_YEAR` demonstrates the transaction boundary and cascades waste/recycling facts only when explicitly requested.

## 2. Column changes

Subprogram signatures use parameter variables, `SQL%ROWTYPE`, bind variables, and table/column attributes rather than positional text or fixed `%TYPE` assumptions where possible. The procedures use `table.column%TYPE` parameters and `%ROWTYPE` collections. `VARCHAR2` source codes are validated through `fn_valid_source_code`.

## 3. Future values

Future values such as source codes, waste thresholds, and valid years are either constants in a package private constant or passed as parameters. `g_valid_year_min`, `g_valid_year_max`, and `g_default_source_id` are visible only in the package body where appropriate.

## 4. Oracle errors

Every subprogram catches `NO_DATA_FOUND`, `TOO_MANY_ROWS`, `DUP_VAL_ON_INDEX`, `VALUE_ERROR`, `ROWTYPE_MISMATCH`, and `INVALID_NUMBER`, with `OTHERS` as a final guard. It raises application errors with clear names or writes an OUT message. No raw Oracle stack trace is returned to a normal caller.

## 5. Transaction boundaries

Procedures use `SAVEPOINT` before modifications and `ROLLBACK TO` on failure. The calling program performs `COMMIT` after confirming the OUT status; this keeps transaction policy under application control. Read-only functions perform no commit.

## 6. Window-function decisions

- Ranking identifies the highest-waste country observations.
- Lag shows whether a country improved or worsened from the previous year.
- Running totals show cumulative waste in a region.
- Moving averages reduce one-year fluctuation for planning.
- Lead identifies the next reported year and gaps.

## 7. Compilation proof

After deployment, run `USER_ERRORS` and ensure zero rows for project object types. Package spec and body compile separately, and test scripts show `USER_OBJECTS.status='VALID'`.

## 8. Naming convention

- Procedures: `prc_<purpose>`
- Functions: `fn_<purpose>`
- Package: `pkg_smart_waste`
- Cursors: `cur_<purpose>`
- Exceptions: `e_<name>`
- Parameters: `p_<name>`; variables: `v_<name>`; collections: `t_<name>`

This convention makes object type and scope identifiable and is consistent across scripts.

## Exception and commit policy

No subprogram commits for normal users. It uses SAVEPOINT/ROLLBACK TO and returns a clear result. The caller decides whether to COMMIT after reading the result.
