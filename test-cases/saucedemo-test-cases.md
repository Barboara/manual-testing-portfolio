# Test Cases – Swag Labs

Environment: https://www.saucedemo.com/ · Chrome (latest) · Password for all users: `secret_sauce`

Status legend: ✅ Passed · ❌ Failed (see linked bug)

## Login

| ID | Title | Preconditions | Steps | Expected result | Priority | Status |
|---|---|---|---|---|---|---|
| TC-01 | Login with valid credentials | Login page is open | 1. Enter username `standard_user` 2. Enter password `secret_sauce` 3. Click **Login** | User is redirected to the product list, page title "Products" is displayed | High | ✅ |
| TC-02 | Login with wrong password | Login page is open | 1. Enter `standard_user` 2. Enter `wrong` 3. Click **Login** | Error "Epic sadface: Username and password do not match any user in this service" is shown, user stays on login page | High | ✅ |
| TC-03 | Login with empty username | Login page is open | 1. Leave username empty 2. Click **Login** | Error "Epic sadface: Username is required" is shown | Medium | ✅ |
| TC-04 | Login with empty password | Login page is open | 1. Enter `standard_user` 2. Leave password empty 3. Click **Login** | Error "Epic sadface: Password is required" is shown | Medium | ✅ |
| TC-05 | Login with locked user | Login page is open | 1. Enter `locked_out_user` 2. Enter `secret_sauce` 3. Click **Login** | Error "Epic sadface: Sorry, this user has been locked out." is shown | High | ✅ |

## Products

| ID | Title | Preconditions | Steps | Expected result | Priority | Status |
|---|---|---|---|---|---|---|
| TC-06 | Product list is displayed | Logged in as `standard_user` | 1. Check the product list | 6 products are displayed, each with image, name, description, price and **Add to cart** button | High | ✅ |
| TC-07 | Sort by Name (Z to A) | Logged in as `standard_user` | 1. Select sorting "Name (Z to A)" | Products are sorted alphabetically descending | Medium | ✅ |
| TC-08 | Sort by Price (low to high) | Logged in as `standard_user` | 1. Select sorting "Price (low to high)" | First product is the cheapest ($7.99), last is the most expensive ($49.99) | Medium | ✅ |
| TC-09 | Sort by Price (high to low) | Logged in as `standard_user` | 1. Select sorting "Price (high to low)" | First product is the most expensive ($49.99) | Medium | ✅ |
| TC-10 | Product images – problem_user | Logged in as `problem_user` | 1. Check product images | Each product shows its own correct image | Medium | ❌ [BUG-001](../bug-reports/BUG-001-wrong-product-images.md) |
| TC-11 | Sorting – problem_user | Logged in as `problem_user` | 1. Select sorting "Name (Z to A)" | Products are sorted alphabetically descending | Medium | ❌ [BUG-002](../bug-reports/BUG-002-sorting-not-working.md) |

## Cart

| ID | Title | Preconditions | Steps | Expected result | Priority | Status |
|---|---|---|---|---|---|---|
| TC-12 | Add product to cart | Logged in as `standard_user`, cart is empty | 1. Click **Add to cart** for "Sauce Labs Backpack" | Cart badge shows 1, button changes to **Remove** | High | ✅ |
| TC-13 | Remove product from product list | TC-12 done | 1. Click **Remove** for "Sauce Labs Backpack" | Cart badge disappears, button changes back to **Add to cart** | Medium | ✅ |
| TC-14 | Cart shows added products | Backpack is in the cart | 1. Click the cart icon | Page "Your Cart" shows "Sauce Labs Backpack", quantity 1, price $29.99 | High | ✅ |
| TC-15 | Add to cart – problem_user | Logged in as `problem_user` | 1. Click **Add to cart** for "Sauce Labs Bolt T-Shirt" | Product is added, cart badge increases | High | ❌ [BUG-003](../bug-reports/BUG-003-add-to-cart-not-working.md) |

## Checkout

| ID | Title | Preconditions | Steps | Expected result | Priority | Status |
|---|---|---|---|---|---|---|
| TC-16 | Checkout – required fields validation | Backpack in cart, on "Checkout: Your Information" | 1. Leave all fields empty 2. Click **Continue** | Error "Error: First Name is required" is shown | High | ✅ |
| TC-17 | Checkout – overview totals | Backpack in cart | 1. Fill First Name, Last Name, Zip 2. Click **Continue** | Overview shows Item total $29.99, Tax $2.40, Total $32.39 | High | ✅ |
| TC-18 | Complete order (E2E) | TC-17 done | 1. Click **Finish** | Page "Checkout: Complete!" with "Thank you for your order!" is shown, cart is empty | Critical | ✅ |
| TC-19 | Checkout form – problem_user | Logged in as `problem_user`, product in cart | 1. Enter First Name "Jana" 2. Enter Last Name "Novakova" | Each value stays in its own field | High | ❌ [BUG-004](../bug-reports/BUG-004-last-name-overwrites-first-name.md) |

## Menu

| ID | Title | Preconditions | Steps | Expected result | Priority | Status |
|---|---|---|---|---|---|---|
| TC-20 | Logout | Logged in as `standard_user` | 1. Open menu (☰) 2. Click **Logout** | User is redirected to the login page | High | ✅ |

## Summary

| Total | Passed | Failed |
|---|---|---|
| 20 | 16 | 4 |
