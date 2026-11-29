# BUG-004 – Typing into "Last Name" overwrites "First Name" in checkout (problem_user)

| Field | Value |
|---|---|
| **Severity** | Critical |
| **Priority** | High |
| **Environment** | https://www.saucedemo.com/ · Chrome (latest) · Windows 11 |
| **User** | `problem_user` / `secret_sauce` |
| **Related test case** | TC-19 |

## Steps to reproduce
1. Log in as `problem_user`
2. Add "Sauce Labs Backpack" to the cart
3. Open the cart and click **Checkout**
4. Enter "Jana" into **First Name**
5. Click into **Last Name** and type "Novakova"

## Expected result
First Name = "Jana", Last Name = "Novakova".

## Actual result
Typing into **Last Name** changes the **First Name** field instead – after typing "Novakova", First Name contains only "a" (the last typed character) and **Last Name** stays empty.
Clicking **Continue** shows "Error: Last Name is required", so the order cannot be completed.

## Notes
- Blocks the purchase flow for this user → Critical.
- Works correctly for `standard_user`.
