Feature: Login
  As a customer of Swag Labs
  I want to log in with my account
  So that I can buy products

  Background:
    Given I am on the Swag Labs login page

  Scenario: Successful login
    When I log in as "standard_user" with password "secret_sauce"
    Then I see the "Products" page

  Scenario: Locked out user cannot log in
    When I log in as "locked_out_user" with password "secret_sauce"
    Then I see the error "Epic sadface: Sorry, this user has been locked out."
    And I stay on the login page

  Scenario Outline: Login validation
    When I log in as "<username>" with password "<password>"
    Then I see the error "<error>"

    Examples:
      | username      | password     | error                                                                     |
      |               |              | Epic sadface: Username is required                                        |
      | standard_user |              | Epic sadface: Password is required                                        |
      | standard_user | wrong        | Epic sadface: Username and password do not match any user in this service |
