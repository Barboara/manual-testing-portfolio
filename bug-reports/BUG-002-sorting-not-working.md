# BUG-002 – Product sorting has no effect (problem_user)

| Field | Value |
|---|---|
| **Severity** | Medium |
| **Priority** | Medium |
| **Environment** | https://www.saucedemo.com/ · Chrome (latest) · Windows 11 |
| **User** | `problem_user` / `secret_sauce` |
| **Related test case** | TC-11 |

## Steps to reproduce
1. Log in as `problem_user`
2. On the Products page open the sorting drop-down
3. Select "Name (Z to A)"

## Expected result
Products are re-ordered alphabetically from Z to A (first product: "Test.allTheThings() T-Shirt (Red)").

## Actual result
The order of products does not change.

## Notes
- Works correctly for `standard_user`.
