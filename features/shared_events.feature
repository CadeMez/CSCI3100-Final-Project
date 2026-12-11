Feature: Shared events
  Workspace members can share events and respond to invitations.

  Scenario: Create an event, invite a member, and accept the invitation
    Given I am signed in as a member of "CUHK Chess Club"
    And a member named "invitee" belongs to "CUHK Chess Club"
    When I create an event called "Club practice" with future dates
    And I invite "invitee" to the event "Club practice"
    Then I should see "Invitation created."
    When I sign in as "invitee"
    And I open the event "Club practice"
    And I accept my invitation
    Then I should see "Invitation response saved."
    When I visit the dashboard
    Then I should see "Club practice"

  Scenario: The workspace owner can cancel a member's event
    Given I am signed in as a member of "CUHK Chess Club"
    When I create an event called "Member meetup" with future dates
    And I am signed in as the owner of "CUHK Chess Club"
    And I cancel the event "Member meetup"
    Then I should see "Event cancelled."

  Scenario: Reject an event whose end is before its start
    Given I am signed in as a member of "CUHK Chess Club"
    When I create an event called "Invalid event" with an end time before its start time
    Then I should see "Ends at must be after the start time"

  Scenario: Only the creator can cancel, and cancelled invitations cannot be accepted
    Given I am signed in as a member of "CUHK Chess Club"
    And a member named "invitee" belongs to "CUHK Chess Club"
    And a member named "noncreator" belongs to "CUHK Chess Club"
    When I create an event called "Club social" with future dates
    And I invite "invitee" to the event "Club social"
    When I sign in as "noncreator"
    And I attempt to cancel the event "Club social" directly
    Then the direct cancellation of "Club social" should be rejected
    When I sign in as the creator of event "Club social"
    And I cancel the event "Club social"
    Then I should see "Cancelled"
    When I sign in as "invitee"
    And I open the event "Club social"
    Then I should not see the button "Save response"
    When I attempt to accept the cancelled event "Club social" directly
    Then the cancelled invitation response should be rejected
