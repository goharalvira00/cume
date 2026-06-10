Feature: Login functionality

  @smoke
  Scenario: Successful login with valid credentials
    Given I am on the login page
    When I enter username "tomsmith" and password "SuperSecretPassword!"
    And I click the login button
    Then I should see the message "You logged into a secure area!"

  @smoke
  Scenario: Failed login with invalid credentials
    Given I am on the login page
    When I enter username "wronguser" and password "wrongpass"
    And I click the login button
    Then I should see the message "Your username is invalid!"

  @regression
  Scenario: Login with empty username
    Given I am on the login page
    When I enter username "" and password "SuperSecretPassword!"
    And I click the login button
    Then I should see the message "Your username is invalid!"

  @regression
  Scenario: Login with empty password
    Given I am on the login page
    When I enter username "tomsmith" and password ""
    And I click the login button
    Then I should see the message "Your password is invalid!"