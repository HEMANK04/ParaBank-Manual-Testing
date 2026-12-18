# Test Summary Report – ParaBank

| Field | Details |
|---|---|
| Project | ParaBank – Manual Functional Testing |
| Application URL | https://parabank.parasoft.com/parabank/index.htm |
| Test Cycle | Cycle 1 |
| Tested By | Hemank |
| Environment | Google Chrome on Windows 11 |

## 1. Summary
Manual functional testing was done on 5 modules of ParaBank: Registration, Login/Logout, Accounts Overview, Transfer Funds and Bill Pay.
48 test cases were designed using Positive/Negative testing, Equivalence Partitioning and Boundary Value Analysis.
47 test cases were executed. 36 passed and 11 failed, and 11 defects were logged.

## 2. Execution Metrics
| Metric | Count |
|---|---|
| Total test cases | 48 |
| Executed | 47 |
| Passed | 36 |
| Failed | 11 |
| Blocked | 0 |
| Not executed | 1 (TC_046) |
| Execution % | 97.9 % |
| Pass % (of executed) | 76.6 % |

## 3. Module-wise Results
| Module | Total | Pass | Fail | Not Executed |
|---|---|---|---|---|
| Registration | 12 | 8 | 4 | 0 |
| Login / Logout | 9 | 9 | 0 | 0 |
| Accounts Overview | 6 | 6 | 0 | 0 |
| Transfer Funds | 10 | 7 | 3 | 0 |
| Bill Pay | 11 | 6 | 4 | 1 |
| **Total** | **48** | **36** | **11** | **1** |

## 4. Defect Summary
| Severity | Count |
|---|---|
| Critical | 2 |
| High | 2 |
| Medium | 5 |
| Low | 2 |
| **Total** | **11** |

### Critical & High Defects
| Bug ID | Title | Severity |
|---|---|---|
| [BUG-006](../bug-reports/BUG-006.md) | Transfer Funds accepts negative amount | Critical |
| [BUG-009](../bug-reports/BUG-009.md) | Bill Pay accepts negative amount | Critical |
| [BUG-004](../bug-reports/BUG-004.md) | Registration accepts only spaces in mandatory fields | High |
| [BUG-011](../bug-reports/BUG-011.md) | Bill payment transaction not shown in Account Activity | High |

The full list is in [bug-reports/README.md](../bug-reports/README.md).

## 5. Observations
- **Amount validation is missing:** Transfer Funds and Bill Pay accept 0 and negative amounts. Transfer also allows the same From and To account.
- **Input format validation is missing:** Zip Code, Phone # and First Name accept invalid characters, and spaces are accepted in mandatory fields.
- **Login / Logout and Accounts Overview** passed all executed test cases.
- **Error handling:** in TC_021 (Back after logout) and TC_037 (amount with 3 decimals), the request is blocked, but a generic "An internal error has occurred and has been logged." page is shown instead of a clear message. This is noted as an improvement area.

## 6. Exit Criteria Status
| Criteria | Met? |
|---|---|
| 100% test cases executed | No – 1 pending (TC_046) |
| All High priority cases executed | No – TC_046 (High) pending |
| No open Critical defects | No – 2 Critical defects open |

## 7. Conclusion & Recommendation
Core flows (registration, login/logout, accounts overview, valid transfer and bill payment) work. The application is **not ready for release** because of 2 Critical defects that let users transfer or pay negative amounts.
Recommendation: fix the negative and zero amount defects first, add input validation, then execute the pending test case (TC_046) and re-test all failed cases in Cycle 2.
