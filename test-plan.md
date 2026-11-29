# Test Plan – Swag Labs (saucedemo.com)

## 1. Introduction
This test plan describes the functional testing of the Swag Labs demo web shop.
It covers the main customer journey: login → product list → cart → checkout → logout.

## 2. Scope

**In scope**
- Login (valid, invalid, empty fields, locked user)
- Product list – display of products, sorting (name A–Z / Z–A, price low–high / high–low)
- Product detail page
- Shopping cart – add, remove, cart badge counter
- Checkout – customer information form validation, order overview (item total, tax, total), order completion
- Side menu – Logout, Reset App State

**Out of scope**
- Performance and load testing
- Security / penetration testing
- Payment processing (the demo app has no real payment)
- Mobile native apps

## 3. Test approach
- Manual functional testing based on written test cases
- Exploratory testing sessions (time-boxed, 30 minutes per area)
- Comparison of `standard_user` (reference behaviour) with `problem_user` to identify defects
- Defects are reported with steps to reproduce, expected and actual result, severity and priority
- Key regression scenarios are automated in a separate repository (Playwright + Python)

## 4. Test environment
| Item | Value |
|---|---|
| Application | https://www.saucedemo.com/ |
| Browsers | Google Chrome (latest), Mozilla Firefox (latest) |
| OS | Windows 11 |
| Test data | Public demo users, password `secret_sauce` |

## 5. Entry criteria
- Application is available
- Test users are available
- Test cases are reviewed

## 6. Exit criteria
- All planned test cases executed
- No open Critical defects
- All High defects reported and reviewed with the team

## 7. Severity definitions
| Severity | Meaning |
|---|---|
| Critical | Main flow is blocked (e.g. order cannot be completed), no workaround |
| High | Important function does not work, workaround is difficult |
| Medium | Function works incorrectly, workaround exists |
| Low | Cosmetic or minor issue |

## 8. Risks
- Demo application can change without notice
- Some defects are intentionally built into specific test users (`problem_user`, `error_user`, `visual_user`)

## 9. Deliverables
- Test cases – [`test-cases/saucedemo-test-cases.md`](test-cases/saucedemo-test-cases.md)
- Defect reports – [`bug-reports/`](bug-reports)
- BDD scenarios – [`bdd/`](bdd)
