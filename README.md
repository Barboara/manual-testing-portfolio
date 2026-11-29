# Manual Testing Portfolio – Swag Labs (saucedemo.com)

Sample manual QA work on the public demo e-commerce application [Swag Labs](https://www.saucedemo.com/).
The goal of this repository is to show how I plan, design, execute and report tests.

> All work here is done on a public demo application. It contains no data or materials from any employer or client.

## Contents

| Folder / file | Description |
|---|---|
| [`test-plan.md`](test-plan.md) | Test plan – scope, approach, environment, entry/exit criteria, risks |
| [`test-cases/saucedemo-test-cases.md`](test-cases/saucedemo-test-cases.md) | 20 functional test cases (login, products, cart, checkout, logout) |
| [`bug-reports/`](bug-reports) | Defect reports written in Jira style |
| [`bdd/`](bdd) | BDD scenarios in Gherkin (Given / When / Then) |

## Application under test

- **URL:** https://www.saucedemo.com/
- **Test users:** `standard_user`, `locked_out_user`, `problem_user`, `performance_glitch_user`, `error_user`, `visual_user`
- **Password:** `secret_sauce` (public demo credentials shown on the login page)

## Techniques used

- Equivalence partitioning and boundary value analysis (login and checkout form validation)
- Positive and negative testing
- End-to-end testing of the purchase flow
- Regression thinking – comparing `standard_user` (expected behaviour) with `problem_user` (defects)
- Defect reporting with severity / priority, steps to reproduce, expected vs. actual result

## Related projects

- [playwright-python-saucedemo](https://github.com/Barboara/playwright-python-saucedemo) – automated UI tests for the same application (Playwright + Python + pytest)

## Author

**Barbora Škuntová** – QA Tester / Test Analyst, ISTQB® Certified Tester Foundation Level
[LinkedIn](https://www.linkedin.com/in/barbora-skuntova)
