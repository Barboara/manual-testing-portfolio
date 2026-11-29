# BUG-001 – All products show the same placeholder image (problem_user)

| Field | Value |
|---|---|
| **Severity** | Medium |
| **Priority** | Medium |
| **Environment** | https://www.saucedemo.com/ · Chrome (latest) · Windows 11 |
| **User** | `problem_user` / `secret_sauce` |
| **Related test case** | TC-10 |

## Steps to reproduce
1. Open https://www.saucedemo.com/
2. Log in as `problem_user` with password `secret_sauce`
3. Look at the product images on the Products page

## Expected result
Each product is shown with its own image (backpack, bike light, T-shirt, …) – same as for `standard_user`.

## Actual result
All six products show the same placeholder image instead of the product photo.

## Notes
- Not reproducible with `standard_user`.
- Customers cannot visually identify the products.
