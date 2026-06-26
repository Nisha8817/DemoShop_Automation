Feature: Product Search and Shopping Cart Management

  Scenario: Search for a product and add it to the cart
    Given the user is on the Demo Web Shop homepage
    When the user searches for "14.1-inch Laptop"
    And clicks on the product from the search results
    And clicks the "Add to Cart" button
    Then the product should be successfully added to the cart
    
    Scenario: Checkout Process with Invalid Data Handling
    Given the user is on the Demo Web Shop homepage
    And the user has a product inside the shopping cart
    When the user opens the shopping cart
    And checks terms of service and clicks checkout
    And selects checkout as guest option
    And attempts to continue billing with empty required fields
    Then a billing validation error message should appear
    When the user enters valid checkout billing data
    And completes all remaining checkout steps
    Then the order confirmation message "Your order has been successfully processed!" should be displayed
    
    Scenario: User Registration with Invalid Data Handling
    Given the user is on the Demo Web Shop homepage
    When the user navigates to the Registration page
    And attempts to register with missing required data fields
    Then a registration form field validation error should appear
    When the user registers with valid unique customer credentials
    Then the registration confirmation message "Your registration completed" should be displayed
    
   Scenario: Login with Valid & Invalid Credentials
    Given the user is on the Demo Web Shop homepage
    When the user navigates to the Login page
    And attempts to log in with invalid customer credentials
    Then a login validation error message should be displayed
    When the user enters the valid credentials of the registered account
    Then the "My account" email link should be displayed at the top

    Scenario: Adding Multiple Products to Cart & Validating Cart Summary
    Given the user is on the Demo Web Shop homepage
    When the user searches for "Computer" items and adds "Build your own cheap computer" to cart
    And the user searches for "Computer" items and adds "Simple Computer" to cart
    And navigating to the checkout shopping cart page view
    Then the cart summary totals grid should display correct items and price calculations

  Scenario: Perform Check-out with Coupon Discount Verification
    Given the user is on the Demo Web Shop homepage
    When the user navigates to a product details page view and adds an item to cart
    And navigates back to the cart page to apply coupon code "test_coupon"
    Then the cart summary should reflect the applied discount calculation

   Scenario: Logging Out and Verifying Session End
    Given the user is on the Demo Web Shop homepage
    When the user ensures they are logged in with valid credentials
    And clicks the logout button from the account navigation links
    Then the user should be logged out and redirected to the home landing page

