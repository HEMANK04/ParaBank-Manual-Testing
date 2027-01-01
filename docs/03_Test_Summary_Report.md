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
All 48 test cases were executed. 35 passed and 13 failed, and 13 defects were logged.

TC_035, TC_046 and TC_048 were run again on 31-Dec-2026: TC_035 changed from Pass to Fail, TC_046 (pending earlier) failed, and TC_048 failed again.

## 2. Execution Metrics
| Metric | Count |
|---|---|
| Total test cases | 48 |
| Executed | 48 |
| Passed | 35 |
| Failed | 13 |
| Blocked | 0 |
| Not executed | 0 |
| Execution % | 100 % |
| Pass % (of executed) | 72.9 % |

## 3. Module-wise Results
| Module | Total | Pass | Fail | Not Executed |
|---|---|---|---|---|
| Registration | 12 | 8 | 4 | 0 |
| Login / Logout | 9 | 9 | 0 | 0 |
| Accounts Overview | 6 | 6 | 0 | 0 |
| Transfer Funds | 10 | 6 | 4 | 0 |
| Bill Pay | 11 | 6 | 5 | 0 |
| **Total** | **48** | **35** | **13** | **0** |

## 4. Defect Summary
| Severity | Count |
|---|---|
| Critical | 3 |
| High | 3 |
| Medium | 5 |
| Low | 2 |
| **Total** | **13** |

### Critical & High Defects
| Bug ID | Title | Severity |
|---|---|---|
| [BUG-006](../bug-reports/BUG-006.md) | Transfer Funds accepts negative amount | Critical |
| [BUG-009](../bug-reports/BUG-009.md) | Bill Pay accepts negative amount | Critical |
| [BUG-012](../bug-reports/BUG-012.md) | Transfer Funds accepts amount greater than available balance | Critical |
| [BUG-004](../bug-reports/BUG-004.md) | Registration accepts only spaces in mandatory fields | High |
| [BUG-011](../bug-reports/BUG-011.md) | Bill payment transaction not shown in Account Activity | High |
| [BUG-013](../bug-reports/BUG-013.md) | Bill Pay accepts amount greater than available balance | High |

The full list is in [bug-reports/README.md](../bug-reports/README.md).

## 5. Observations
- **Amount validation is missing:** Transfer Funds and Bill Pay accept 0 and negative amounts. Transfer also allows the same From and To account.
- **Balance check is missing:** Transfer Funds and Bill Pay accept more than the available balance.
- **Bill Pay from the UI does not debit the account:** the success message is shown, but balance and activity do not change. The API debits correctly.
- **API checks:** 15 of 15 executed; 10 passed and 5 failed. The failures match BUG-005, 006, 007, 009 and 012. See [04_API_DB_Test_Cases.md](04_API_DB_Test_Cases.md).
- **Database checks:** 9 of 9 executed on a local ParaBank; 7 passed and 2 failed. Zero and negative amounts are saved (BUG-005, 006) and an account balance can go negative (BUG-012). BUG-011 was not seen on the local copy, so it may be specific to the public site.
- **Input format validation is missing:** Zip Code, Phone # and First Name accept invalid characters, and spaces are accepted in mandatory fields.
- **Login / Logout and Accounts Overview** passed all executed test cases.
- **Error handling:** in TC_021 (Back after logout) and TC_037 (amount with 3 decimals), the request is blocked, but a generic "An internal error has occurred and has been logged." page is shown instead of a clear message. This is noted as an improvement area.

## 6. Exit Criteria Status
| Criteria | Met? |
|---|---|
| 100% test cases executed | Yes |
| All High priority cases executed | Yes |
| No open Critical defects | No – 3 Critical defects open |

## 7. Conclusion & Recommendation
Registration, login/logout, accounts overview and valid transfers work. Bill payment shows success but does not debit the account. The application is **not ready for release** because of 3 Critical defects that let users transfer or pay negative amounts and transfer more than their balance.
Recommendation: fix the negative and zero amount defects first, add input validation, add a balance check, fix the bill payment debit, and re-test all failed cases in Cycle 2.
