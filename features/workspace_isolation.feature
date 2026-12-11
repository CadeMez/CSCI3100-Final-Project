Feature: Workspace isolation
  Workspace membership limits access and membership management.

  Scenario: A Hall Friends member cannot open anything in CUHK Chess Club
    Given I am signed in as a member of "Hall Friends"
    And a contact named "Chess roster" exists in "CUHK Chess Club"
    And an event named "Chess meetup" exists in "CUHK Chess Club"
    When I open the workspace "CUHK Chess Club"
    Then I should receive a not found response
    When I open contacts in "CUHK Chess Club"
    Then I should receive a not found response
    When I open events in "CUHK Chess Club"
    Then I should receive a not found response

  Scenario: A non-owner member cannot manage memberships
    Given I am signed in as a member of "CUHK Chess Club"
    When I open memberships in "CUHK Chess Club"
    Then I should see the workspace-owner-only alert
