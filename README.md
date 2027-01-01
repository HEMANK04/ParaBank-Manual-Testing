# ParaBank – Manual Testing Project

Manual functional testing of **[ParaBank](https://parabank.parasoft.com/parabank/index.htm)**, a demo online banking web application by Parasoft.
This project covers the full manual testing life cycle (STLC): test planning, test case design, execution, defect reporting, traceability and test summary reporting.

![Type](https://img.shields.io/badge/Testing-Manual-blue) ![Cases](https://img.shields.io/badge/Test%20Cases-48-green) ![Bugs](https://img.shields.io/badge/Bugs%20Found-13-red) ![Modules](https://img.shields.io/badge/Modules-5-orange) ![Coverage](https://img.shields.io/badge/Requirement%20Coverage-100%25-brightgreen)

---

## 📌 Project Overview
| Item | Details |
|---|---|
| Application | ParaBank (online banking demo) |
| Testing Type | Manual – Functional, UI, Negative, Boundary Value |
| Modules | Registration, Login/Logout, Accounts Overview, Transfer Funds, Bill Pay |
| Test Cases | 48 (15 Positive, 27 Negative, 6 Boundary Value) |
| Techniques | Equivalence Partitioning, Boundary Value Analysis, Positive & Negative testing |
| API / DB checks | 15 API checks in Postman (10 Pass, 5 Fail), 9 database checks in SQL (7 Pass, 2 Fail) |
| Tools | MS Excel, Google Chrome, Postman, SQL (HyperSQL), Docker, GitHub |

## 📂 Project Structure
```
ParaBank-Manual-Testing/
├── README.md
├── docs/
│   ├── 01_Test_Plan.md              # Scope, approach, entry/exit criteria, risks
│   ├── 02_RTM.md                    # Requirement Traceability Matrix
│   ├── 03_Test_Summary_Report.md    # Final execution report
│   └── 04_API_DB_Test_Cases.md      # API and database checks with results
├── test-cases/
│   ├── ParaBank_Test_Cases.xlsx     # Test Cases, RTM, Bug Log, Summary (auto-calculated)
│   └── ParaBank_Test_Cases.csv      # Same test cases, viewable directly on GitHub
├── bug-reports/
│   ├── README.md                    # List of all 13 bugs
│   ├── BUG-001.md ... BUG-013.md    # Detailed bug reports
│   └── Bug_Report_Template.md       # Standard defect report format
├── api-testing/                     # Postman collection
├── sql-testing/                     # SQL queries and results for database checks
└── screenshots/                     # Evidence for failed cases and bugs
```

## 🧪 Modules & Test Coverage
| Req ID | Module | Test Cases | Key Scenarios |
|---|---|---|---|
| REQ-01 | Registration | TC_001 – TC_012 | Valid sign-up, mandatory fields, password mismatch, duplicate username, field validation |
| REQ-02 | Login / Logout | TC_013 – TC_021 | Valid/invalid login, empty fields, case sensitivity, masking, logout, session after logout |
| REQ-03 | Accounts Overview | TC_022 – TC_027 | Account list, Total calculation, new account, details, activity filter, balance update |
| REQ-04 | Transfer Funds | TC_028 – TC_037 | Valid transfer, empty/alphabetic amount, 0 / 0.01 / negative, exact & over balance, same account |
| REQ-05 | Bill Pay | TC_038 – TC_048 | Valid payment, mandatory fields, account # mismatch, amount validation, balance deduction |

## 🎯 Test Design Techniques Used
- **Equivalence Partitioning:** valid vs invalid classes for amount, zip code, phone and account number (numbers, alphabets, special characters, blank).
- **Boundary Value Analysis:** amount = `0`, `0.01`, `-50`, exact available balance, balance `+ 0.01`.
- **Positive & Negative Testing:** every form is tested with valid data and with invalid or missing data.

## 📊 Excel Workbook Sheets
| Sheet | Purpose |
|---|---|
| Instructions | How to execute and update the workbook |
| Test Cases | 48 detailed test cases with steps, data, expected result, status dropdown |
| RTM | Requirement → test case mapping with live Pass/Fail counts |
| Bug Log | Defect tracker with severity, priority and status dropdowns |
| Summary | Auto-calculated execution %, pass %, module-wise results |

## 🐞 Defect Life Cycle
`New → Open → Fixed → Retest → Closed` (or `Rejected` / `Deferred`)

## 📈 Test Execution Results
| Executed | Passed | Failed | Defects Logged | Critical |
|---|---|---|---|---|
| 48 / 48 | 35 | 13 | 13 | 3 |

**Key findings:** Transfer Funds and Bill Pay accept negative and zero amounts, both accept more than the available balance, a UI bill payment is not debited or listed in account activity, and registration fields have no input format validation.

Full details: [Test Summary Report](docs/03_Test_Summary_Report.md) · [Bug Reports](bug-reports/README.md)

## 🛠️ Skills Demonstrated
STLC · Test Planning · Test Case Design · EP & BVA · Functional & UI Testing · Negative Testing · API Testing (Postman) · Database Testing (SQL) · Defect Reporting · RTM · Test Reporting

## 👤 Author
**Hemank** – QA / Software Tester
[LinkedIn](#) · [GitHub](https://github.com/HEMANK04)
