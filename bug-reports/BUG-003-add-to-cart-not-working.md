# BUG-003 – "Add to cart" does nothing for some products (problem_user)

| Field | Value |
|---|---|
| **Severity** | High |
| **Priority** | High |
| **Environment** | https://www.saucedemo.com/ · Chrome (latest) · Windows 11 |
| **User** | `problem_user` / `secret_sauce` |
| **Related test case** | TC-15 |

## Steps to reproduce
1. Log in as `problem_user`
2. Click **Add to cart** for "Sauce Labs Backpack" – cart badge shows 1
3. Click **Add to cart** for "Sauce Labs Bolt T-Shirt"

## Expected result
The T-shirt is added to the cart, the cart badge shows 2 and the button changes to **Remove**.

## Actual result
Nothing happens – the cart badge stays at 1 and the button still shows **Add to cart**.
The same behaviour was observed for "Sauce Labs Fleece Jacket" and "Test.allTheThings() T-Shirt (Red)".

## Notes
- Customers cannot buy these products → direct loss of sales, therefore High severity.
