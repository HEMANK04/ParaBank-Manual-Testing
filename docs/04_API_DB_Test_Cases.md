# API and Database Test Cases – ParaBank

These checks repeat the main UI test cases at API and database level. They are counted separately from the 48 UI test cases.

## API checks (Postman)
Collection: `api-testing/ParaBank_API.postman_collection.json`

The results below are from the Postman collection run on 31-Dec-2026 against the public ParaBank site: 14 requests, 16 tests, 11 passed, 5 failed. API_01 was run separately in Postman on the same day and passed. Total: 15 of 15 executed, 10 Pass, 5 Fail.

Evidence: [API_01](../screenshots/API_01.png), [run 1](../screenshots/API_run_1.png), [run 2](../screenshots/API_run_2.png), [run 3](../screenshots/API_run_3.png)

| ID | Check | Related UI case / bug | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| API_01 | Login - valid | TC_013 | 200, customer returned | 200, customer 12767 returned | Pass |
| API_02 | Login - wrong password | TC_014 | 4xx error | 400, "Invalid username and/or password" | Pass |
| API_03 | Get accounts | TC_022 | 200, account list | 200, account 14121 returned | Pass |
| API_04 | Open savings account | TC_024 | 200, new account id | 200, account 15120 created | Pass |
| API_05 | Balance before transfer | TC_027 | 200, balance returned | 200, balance 415.50 | Pass |
| API_06 | Transfer - valid 10 | TC_028 | 200 | 200, $10 transferred | Pass |
| API_07 | Balance after transfer | TC_027 | Balance reduced by exactly 10 | 405.50 (415.50 - 10) | Pass |
| API_08 | Bill pay - valid 20 | TC_038 | 200 | 200, balance 385.50 (405.50 - 20) | Pass |
| API_09 | Bill payment in transactions | TC_048 / BUG-011 | Payment is listed | "Bill Payment to Airtel", 20.00 is listed | Pass |
| API_10 | Transfer - amount 0 | TC_031 / BUG-005 | Rejected (4xx) | 200, 0 transfer accepted | Fail |
| API_11 | Transfer - negative amount | TC_033 / BUG-006 | Rejected (4xx) | 200, -50 accepted; From account increased by 50 | Fail |
| API_12 | Transfer - same account | TC_036 / BUG-007 | Rejected (4xx) | 200, accepted | Fail |
| API_13 | Bill pay - negative amount | TC_045 / BUG-009 | Rejected (4xx) | 200, -100 accepted; From account increased by 100 | Fail |
| API_14 | Transfer - more than balance | TC_035 / BUG-012 | Rejected (4xx) | 200, 99999999 accepted; balance -99999463.50 | Fail |
| API_15 | Get account - invalid id | - | 4xx error | 400, "Could not find account #99999999" | Pass |

## Database checks (SQL)
Queries: `sql-testing/ParaBank_DB_Checks.sql`. Environment: local ParaBank in Docker, HyperSQL database.

Run on 01-Jan-2027 for user sqltest01: 9 of 9 executed, 7 Pass, 2 Fail. Full output: [SQL_Results.txt](../sql-testing/SQL_Results.txt)

Note: BUG-011 was not seen on the local copy. A bill payment from the UI was debited and saved there.

| ID | Check | Related UI case / bug | Expected Result | Actual Result | Status |
|---|---|---|---|---|---|
| DB_01 | Registered user is saved | TC_001 | 1 row | 1 row, details correct | Pass |
| DB_02 | Duplicate usernames | TC_007 | 0 rows | 0 rows | Pass |
| DB_03 | Users with blank names | TC_011 / BUG-004 | 0 rows | 0 rows (no blank-name user was registered on this copy, so BUG-004 was not re-tested here) | Pass |
| DB_04 | Accounts of the user | TC_022 | Same as Accounts Overview | 13566: 1405.50, 13677: -940.00; same as UI | Pass |
| DB_05 | Total balance | TC_023 | Same as Total on the UI | 465.50; same as UI | Pass |
| DB_06 | Transfer entries | TC_028 | Sent and Received entries | Transfer of 10 is saved as Sent on 13566; 1000 as Received | Pass |
| DB_07 | Bill payment is saved | TC_048 / BUG-011 | 1 row per payment | Payments of 20 (API) and 30 (UI) are both saved | Pass |
| DB_08 | Zero or negative amounts | BUG-005, 006, 008, 009 | 0 rows | 6 rows: 4 from the 0 and -50 transfers, 2 from sample data | Fail |
| DB_09 | Overdrawn accounts | TC_035, TC_046 | 0 rows | 1 row: 13677 has -940.00 after a transfer of 1000 from a balance of 60 | Fail |
