Feature: User account management
  As a user, I want to register, reset my password, and update my profile so that I can manage my account effectively.

  # User Story 1: User Registration
  Scenario: Successful user registration
    Given a new user is on the registration page
    When the user enters a valid name, email, and password
    And submits the registration form
    Then the system should validate the email format and password strength
    And the registration should be successful
    And the user should be redirected to the welcome page

  # User Story 2: Password Reset
  Scenario: User requests a password reset link
    Given a user is on the password reset page
    When the user requests a password reset link via email
    Then the system should send a reset link to the user's email
    And the reset link should expire after 24 hours

  Scenario: User resets password with a valid link
    Given the user has received a valid password reset link
    When the user sets a new password that meets security requirements
    Then the password should be updated successfully

  # User Story 3: Profile Update
  Scenario: User updates profile information
    Given a logged-in user is on the profile update page
    When the user updates their name, email, and profile picture
    And submits the changes
    Then the system should validate the email format
    And the changes should be saved and reflected immediately
