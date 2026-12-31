# Requirement Traceability Matrix (RTM) – ParaBank

The RTM maps every requirement to the test cases that cover it. Live pass/fail counts are in the **RTM** sheet of `test-cases/ParaBank_Test_Cases.xlsx`.

| Req ID | Module | Requirement | Test Case IDs | Total TCs | Coverage |
|---|---|---|---|---|---|
| REQ-01 | Registration | A new user can register by filling First Name, Last Name, Address, City, State, Zip Code, Phone #, SSN, Username, Password and Confirm. All fields except Phone # are mandatory; passwords must match; username must be unique. | TC_001 – TC_012 | 12 | Covered |
| REQ-02 | Login / Logout | A registered user can log in with valid Username and Password, cannot log in with invalid or empty credentials, and can log out. | TC_013 – TC_021 | 9 | Covered |
| REQ-03 | Accounts Overview | A logged-in user can see all their accounts with Account number, Balance and Available Amount, a correct Total, and open account details/activity. | TC_022 – TC_027 | 6 | Covered |
| REQ-04 | Transfer Funds | A logged-in user can transfer a valid amount between their own accounts; invalid amounts are rejected and balances update correctly. | TC_028 – TC_037 | 10 | Covered |
| REQ-05 | Bill Pay | A logged-in user can pay a bill by entering payee details, account number (with verification) and amount; mandatory fields and invalid values are validated. | TC_038 – TC_048 | 11 | Covered |

**Total requirements:** 5 &nbsp;|&nbsp; **Total test cases:** 48 &nbsp;|&nbsp; **Requirement coverage:** 100%

## API and Database Coverage

| Req ID | API checks | Database checks |
|---|---|---|
| REQ-01 | - | DB_01, DB_02, DB_03 |
| REQ-02 | API_01, API_02 | - |
| REQ-03 | API_03, API_04, API_05, API_07, API_15 | DB_04, DB_05 |
| REQ-04 | API_06, API_10, API_11, API_12, API_14 | DB_06, DB_08, DB_09 |
| REQ-05 | API_08, API_09, API_13 | DB_07, DB_08, DB_09 |

Details and results: [04_API_DB_Test_Cases.md](04_API_DB_Test_Cases.md)

## Test Case List

| TC ID | Req ID | Module | Test Case Title | Technique | Priority |
|---|---|---|---|---|---|
| TC_001 | REQ-01 | Registration | Verify registration with all valid details | Positive | High |
| TC_002 | REQ-01 | Registration | Verify registration with all fields empty | Negative | High |
| TC_003 | REQ-01 | Registration | Verify error when First Name is empty | Negative | High |
| TC_004 | REQ-01 | Registration | Verify error when SSN is empty | Negative | Medium |
| TC_005 | REQ-01 | Registration | Verify registration without Phone # (optional field) | Positive | Medium |
| TC_006 | REQ-01 | Registration | Verify error when Password and Confirm do not match | Negative | High |
| TC_007 | REQ-01 | Registration | Verify error when Username already exists | Negative | High |
| TC_008 | REQ-01 | Registration | Verify Zip Code field with alphabets (invalid class) | Negative | Medium |
| TC_009 | REQ-01 | Registration | Verify Phone # field with alphabets/special characters | Negative | Low |
| TC_010 | REQ-01 | Registration | Verify First Name with numbers/special characters | Negative | Low |
| TC_011 | REQ-01 | Registration | Verify mandatory fields with only spaces | Negative | Medium |
| TC_012 | REQ-01 | Registration | Verify Password and Confirm fields are masked | Positive | Medium |
| TC_013 | REQ-02 | Login / Logout | Verify login with valid Username and Password | Positive | High |
| TC_014 | REQ-02 | Login / Logout | Verify login with valid Username and wrong Password | Negative | High |
| TC_015 | REQ-02 | Login / Logout | Verify login with unregistered Username | Negative | High |
| TC_016 | REQ-02 | Login / Logout | Verify login with both fields empty | Negative | High |
| TC_017 | REQ-02 | Login / Logout | Verify login with Password empty | Negative | Medium |
| TC_018 | REQ-02 | Login / Logout | Verify Password is case-sensitive | Negative | Medium |
| TC_019 | REQ-02 | Login / Logout | Verify Password field is masked on login panel | Positive | Medium |
| TC_020 | REQ-02 | Login / Logout | Verify user can log out | Positive | High |
| TC_021 | REQ-02 | Login / Logout | Verify Back button after logout does not show account data | Negative | High |
| TC_022 | REQ-03 | Accounts Overview | Verify Accounts Overview page loads after login | Positive | High |
| TC_023 | REQ-03 | Accounts Overview | Verify Total equals sum of all account balances | Positive | High |
| TC_024 | REQ-03 | Accounts Overview | Verify newly opened account appears in overview | Positive | High |
| TC_025 | REQ-03 | Accounts Overview | Verify clicking an account number opens Account Details | Positive | Medium |
| TC_026 | REQ-03 | Accounts Overview | Verify Account Activity filter by Activity Period and Type | Positive | Low |
| TC_027 | REQ-03 | Accounts Overview | Verify balances update after a fund transfer | Positive | High |
| TC_028 | REQ-04 | Transfer Funds | Verify transfer of valid amount between own accounts | Positive | High |
| TC_029 | REQ-04 | Transfer Funds | Verify transfer with Amount field empty | Negative | High |
| TC_030 | REQ-04 | Transfer Funds | Verify transfer with alphabetic amount | Negative | High |
| TC_031 | REQ-04 | Transfer Funds | Verify transfer with amount 0 | Boundary Value | High |
| TC_032 | REQ-04 | Transfer Funds | Verify transfer with minimum amount 0.01 | Boundary Value | Medium |
| TC_033 | REQ-04 | Transfer Funds | Verify transfer with negative amount | Negative | High |
| TC_034 | REQ-04 | Transfer Funds | Verify transfer of amount exactly equal to available balance | Boundary Value | Medium |
| TC_035 | REQ-04 | Transfer Funds | Verify transfer of amount greater than available balance | Boundary Value | High |
| TC_036 | REQ-04 | Transfer Funds | Verify transfer when From and To account are the same | Negative | Medium |
| TC_037 | REQ-04 | Transfer Funds | Verify amount with more than 2 decimal places | Negative | Low |
| TC_038 | REQ-05 | Bill Pay | Verify bill payment with all valid details | Positive | High |
| TC_039 | REQ-05 | Bill Pay | Verify Send Payment with all fields empty | Negative | High |
| TC_040 | REQ-05 | Bill Pay | Verify error when Payee Name is empty | Negative | Medium |
| TC_041 | REQ-05 | Bill Pay | Verify error when Account # and Verify Account # do not match | Negative | High |
| TC_042 | REQ-05 | Bill Pay | Verify Account # with alphabets | Negative | Medium |
| TC_043 | REQ-05 | Bill Pay | Verify Amount with alphabets | Negative | High |
| TC_044 | REQ-05 | Bill Pay | Verify Amount 0 | Boundary Value | High |
| TC_045 | REQ-05 | Bill Pay | Verify negative Amount | Negative | High |
| TC_046 | REQ-05 | Bill Pay | Verify Amount greater than available balance | Boundary Value | High |
| TC_047 | REQ-05 | Bill Pay | Verify Zip Code with alphabets | Negative | Low |
| TC_048 | REQ-05 | Bill Pay | Verify From account balance reduces after bill payment | Positive | High |
