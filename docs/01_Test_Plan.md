# Test Plan – ParaBank Web Application

| Field | Details |
|---|---|
| Project | ParaBank – Manual Functional Testing |
| Application URL | https://parabank.parasoft.com/parabank/index.htm |
| Document Version | 1.0 |
| Prepared By | Hemank |
| Test Type | Manual – Functional, UI, Negative, Boundary |

---

## 1. Introduction
ParaBank is a demo online banking web application by Parasoft. Users can register, log in, view accounts, transfer money and pay bills.
This test plan covers manual functional testing of the main customer-facing banking flows.

## 2. Objectives
- Check that core banking features work as expected for an end user.
- Check that invalid inputs are rejected with clear error messages.
- Find defects, report them clearly, and track them to closure.
- Show requirement coverage through a Requirement Traceability Matrix (RTM).

## 3. Scope

### 3.1 In Scope
| Module | Features Covered |
|---|---|
| Registration | New user sign-up, mandatory fields, password match, duplicate username, input validation |
| Login / Logout | Valid/invalid login, empty fields, case sensitivity, password masking, logout, session after logout |
| Accounts Overview | Account list, Total calculation, open new account, account details, activity filter, balance update |
| Transfer Funds | Valid transfer, empty/invalid amount, boundary values, insufficient balance, same account |
| Bill Pay | Valid payment, mandatory fields, account number verification, amount validation, balance deduction |

**API testing (Postman):** REST endpoints for login, accounts, transfer and bill pay.

**Database testing (SQL):** data saved by registration, transfer and bill pay. Done on a local ParaBank, because the public site gives no database access.

### 3.2 Out of Scope
- Performance, load and security (penetration) testing
- SOAP services (REST API is in scope for the 5 modules)
- Admin Page, Request Loan, Find Transactions, Update Contact Info
- Mobile apps and cross-browser compatibility beyond the main browser
- Automation testing

## 4. Test Approach
| Item | Approach |
|---|---|
| Testing type | Black-box functional testing, UI testing, negative testing, regression of fixed defects |
| Test design techniques | **Equivalence Partitioning (EP)** – valid vs invalid input classes (numbers, alphabets, special characters, blank)<br>**Boundary Value Analysis (BVA)** – amount = 0, 0.01, negative, exact balance, balance + 0.01<br>**Positive / Negative testing** for every form |
| Test levels | System testing |
| Defect process | New → Open → Fixed → Retest → Closed (or Rejected / Deferred) |

## 5. Test Environment
| Item | Details |
|---|---|
| Application | ParaBank (public demo) |
| Browser | Google Chrome (latest) |
| OS | Windows 10/11 |
| Tools | MS Excel (test cases, RTM, bug log), Postman (API), Docker and SQL on HyperSQL (database), Snipping Tool (screenshots), GitHub (documentation) |
| Test data | Dummy data only – no real personal details |

## 6. Entry Criteria
- Application URL is accessible and stable.
- Test plan and test cases are reviewed.
- Test environment (browser, internet) is ready.
- Test data is prepared.

## 7. Exit Criteria
- 100% of planned test cases are executed.
- All High priority test cases are executed.
- No open Critical defects; all High defects are reported and tracked.
- Test Summary Report is prepared.

## 8. Suspension & Resumption Criteria
- **Suspend** if the site is down, or a blocking defect stops more than 30% of test cases (for example, login not working).
- **Resume** when the site is available again or the blocking defect is fixed.

## 9. Deliverables
| Deliverable | Location |
|---|---|
| Test Plan | `docs/01_Test_Plan.md` |
| Test Cases (48) | `test-cases/ParaBank_Test_Cases.xlsx` → sheet *Test Cases* |
| Requirement Traceability Matrix | `docs/02_RTM.md` and Excel sheet *RTM* |
| Bug Report Template & Bug Reports | `bug-reports/` and Excel sheet *Bug Log* |
| Test Summary Report | `docs/03_Test_Summary_Report.md` and Excel sheet *Summary* |
| Screenshots | `screenshots/` |

## 10. Roles & Responsibilities
| Role | Name | Responsibility |
|---|---|---|
| QA Tester | Hemank | Test planning, test case design, execution, defect reporting, reporting |

## 11. Severity & Priority Definitions
| Severity | Meaning |
|---|---|
| Critical | Main feature broken, no workaround (e.g. cannot log in, money lost) |
| High | Major feature gives wrong result (e.g. wrong balance, invalid transfer accepted) |
| Medium | Feature works but validation or message is wrong |
| Low | Cosmetic / UI text issue |

| Priority | Meaning |
|---|---|
| High | Fix immediately |
| Medium | Fix in the normal cycle |
| Low | Fix when time allows |

## 12. Risks & Mitigation
| Risk | Mitigation |
|---|---|
| Public demo site may be down or data reset at any time | Re-register a test user; note the date and time in remarks |
| No official requirement document | Expected results based on standard banking behaviour (see Assumptions) |
| Shared site – other users change data | Use unique usernames and verify own accounts only |

## 13. Assumptions
- ParaBank does not publish a requirement specification. Requirements (REQ-01 to REQ-05) were written from the visible UI and standard online-banking rules, for example "amount must be greater than 0" and "cannot transfer more than the available balance".
- If ParaBank behaves differently from these rules, the test case is marked **Fail** and a defect is logged.
