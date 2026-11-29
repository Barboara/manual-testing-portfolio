Feature: Checkout
  As a logged in customer
  I want to buy products from my cart
  So that I receive my order

  Background:
    Given I am logged in as "standard_user"
    And I have added "Sauce Labs Backpack" to the cart

  Scenario: Successful order
    When I open the cart
    And I click "Checkout"
    And I fill in First Name "Jana", Last Name "Novakova" and Zip "73581"
    And I click "Continue"
    Then I see Item total "$29.99", Tax "$2.40" and Total "$32.39"
    When I click "Finish"
    Then I see the message "Thank you for your order!"
    And the cart is empty

  Scenario: First name is required
    When I open the cart
    And I click "Checkout"
    And I click "Continue" without filling the form
    Then I see the error "Error: First Name is required"
