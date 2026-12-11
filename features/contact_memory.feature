Feature: Contact memory
  Members can keep private notes on workspace contacts.

  Scenario: Search for a contact and keep a note private
    Given I am signed in as a member of "CUHK Chess Club"
    And a member named "member B" belongs to "CUHK Chess Club"
    When I create a contact named "Mina Chen" with email "mina.chen@example.test"
    And I search contacts for "Mina"
    Then I should see "Mina Chen"
    When I open the contact "Mina Chen"
    And I add a private note "Prefers weekend games" to "Mina Chen"
    Then I should see "Prefers weekend games"
    When I sign in as "member B"
    And I open the contact "Mina Chen"
    Then I should not see "Prefers weekend games"

  Scenario: A non-member cannot open a workspace's contacts
    Given I am signed in as a member of "CUHK Chess Club"
    And "Visitor" is not a member of "CUHK Chess Club"
    When I sign in as "Visitor"
    And I open contacts in "CUHK Chess Club"
    Then I should receive a not found response
