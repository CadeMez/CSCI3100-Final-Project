Feature: Follow-ups
  Members can track their own reminders on contacts.

  Scenario: Create a follow-up, see it on the dashboard, and keep it private
    Given I am signed in as a member of "CUHK Chess Club"
    And a member named "member B" belongs to "CUHK Chess Club"
    And a contact named "Mina Chen" exists in "CUHK Chess Club"
    When I create a follow-up for "Mina Chen" with description "Send the club schedule" due in 3 days
    Then I should see "Send the club schedule"
    When I visit the dashboard
    Then I should see "Send the club schedule"
    When I sign in as "member B"
    And I open the follow-up "Send the club schedule"
    Then I should receive a not found response

  Scenario: Missing follow-up details show validation errors
    Given I am signed in as a member of "CUHK Chess Club"
    And a contact named "Mina Chen" exists in "CUHK Chess Club"
    When I submit a follow-up without a description or due date
    Then I should see validation errors for "Description can't be blank" and "Due on can't be blank"
