module KonnectSteps
  PASSWORD = "password123"

  def tracked_user(name)
    @tracked_users ||= {}
    @tracked_users[name] ||= begin
      @user_sequence ||= 0
      @user_sequence += 1
      User.create!(
        email: "cucumber-user-#{@user_sequence}@example.test",
        password: PASSWORD
      )
    end
  end

  def workspace_for(name)
    @tracked_workspaces ||= {}
    @tracked_workspaces[name] ||= begin
      owner = tracked_user("owner of #{name}")
      workspace = Workspace.create!(name: name, owner: owner)
      add_member(owner, workspace, "owner")
      workspace
    end
  end

  def add_member(user, workspace, role = "member")
    Membership.find_or_create_by!(user: user, workspace: workspace) do |membership|
      membership.role = role
    end
  end

  def tracked_contact(name, workspace)
    @tracked_contacts ||= {}
    @tracked_contacts[name] ||= workspace.contacts.create!(name: name)
  end

  def tracked_event(name, workspace)
    @tracked_events ||= {}
    @tracked_events[name] ||= begin
      starts_at = 2.days.from_now
      workspace.events.create!(
        title: name,
        creator: workspace.owner,
        starts_at: starts_at,
        ends_at: starts_at + 1.hour
      )
    end
  end

  def tracked_follow_up(description)
    @tracked_follow_ups ||= {}
    @tracked_follow_ups.fetch(description) do
      FollowUp.find_by!(description: description)
    end
  end

  def tracked_contact_for(name)
    @tracked_contacts ||= {}
    @tracked_contacts.fetch(name) { Contact.find_by!(name: name) }
  end

  def tracked_event_for(name)
    @tracked_events ||= {}
    @tracked_events.fetch(name) { Event.find_by!(title: name) }
  end

  def sign_in_as(user)
    click_button("Sign out") if page.has_button?("Sign out")
    visit new_user_session_path
    fill_in "Email", with: user.email
    fill_in "Password", with: PASSWORD
    click_button "Log in"
    @current_user = user
  end

  def create_event_through_form(title, starts_at, ends_at)
    visit new_workspace_event_path(@workspace)
    fill_in "Title", with: title
    fill_in "Starts at", with: starts_at.strftime("%Y-%m-%dT%H:%M")
    fill_in "Ends at", with: ends_at.strftime("%Y-%m-%dT%H:%M")
    click_button "Create Event"
    @tracked_events ||= {}
    event = Event.find_by(workspace: @workspace, title: title)
    @tracked_events[title] = event if event
  end

  def assert_status(expected)
    actual = page.status_code
    raise "Expected HTTP #{expected}, received #{actual}" unless actual == expected
  end
end

World(KonnectSteps)

Given("I am signed in as a member of {string}") do |workspace_name|
  @workspace = workspace_for(workspace_name)
  @current_user = tracked_user("current member of #{workspace_name}")
  add_member(@current_user, @workspace)
  sign_in_as(@current_user)
end

Given("I am signed in as the owner of {string}") do |workspace_name|
  @workspace = workspace_for(workspace_name)
  @current_user = @workspace.owner
  sign_in_as(@current_user)
end

Given("a member named {string} belongs to {string}") do |name, workspace_name|
  workspace = workspace_for(workspace_name)
  add_member(tracked_user(name), workspace)
end

Given("{string} is not a member of {string}") do |name, workspace_name|
  workspace_for(workspace_name)
  tracked_user(name)
end

Given("a contact named {string} exists in {string}") do |contact_name, workspace_name|
  tracked_contact(contact_name, workspace_for(workspace_name))
end

Given("an event named {string} exists in {string}") do |event_name, workspace_name|
  tracked_event(event_name, workspace_for(workspace_name))
end

When("I sign in as {string}") do |name|
  sign_in_as(tracked_user(name))
end

When("I sign in as the creator of event {string}") do |event_name|
  sign_in_as(tracked_event_for(event_name).creator)
end

When("I visit the dashboard") do
  visit root_path
end

When("I open the workspace {string}") do |workspace_name|
  visit workspace_path(workspace_for(workspace_name))
end

When("I open contacts in {string}") do |workspace_name|
  visit workspace_contacts_path(workspace_for(workspace_name))
end

When("I open events in {string}") do |workspace_name|
  visit workspace_events_path(workspace_for(workspace_name))
end

When("I open memberships in {string}") do |workspace_name|
  visit workspace_memberships_path(workspace_for(workspace_name))
end

When("I create a contact named {string} with email {string}") do |name, email|
  visit new_workspace_contact_path(@workspace)
  fill_in "Name", with: name
  fill_in "Email", with: email
  click_button "Create Contact"
  @tracked_contacts ||= {}
  @tracked_contacts[name] = Contact.find_by!(workspace: @workspace, name: name)
end

When("I search contacts for {string}") do |query|
  visit workspace_contacts_path(@workspace)
  fill_in "Search contacts", with: query
  click_button "Search"
end

When("I open the contact {string}") do |name|
  contact = tracked_contact_for(name)
  visit workspace_contact_path(contact.workspace, contact)
end

When("I add a private note {string} to {string}") do |body, contact_name|
  contact = tracked_contact_for(contact_name)
  visit workspace_contact_notes_path(contact.workspace, contact)
  fill_in "Body", with: body
  find("input[type=submit]").click
end

When("I open the follow-ups for {string}") do |contact_name|
  contact = tracked_contact_for(contact_name)
  visit workspace_contact_follow_ups_path(contact.workspace, contact)
end

When("I create a follow-up for {string} with description {string} due in {int} days") do |contact_name, description, days|
  contact = tracked_contact_for(contact_name)
  visit workspace_contact_follow_ups_path(@workspace, contact)
  fill_in "Description", with: description
  fill_in "Due on", with: (Date.current + days.days).to_s
  find("input[type=submit]").click
  @tracked_follow_ups ||= {}
  @tracked_follow_ups[description] = FollowUp.find_by!(contact: contact, description: description)
end

When("I submit a follow-up without a description or due date") do
  contact = @tracked_contacts.values.find { |candidate| candidate.workspace == @workspace }
  raise "No contact has been created for #{@workspace.name}" unless contact

  visit workspace_contact_follow_ups_path(@workspace, contact)
  fill_in "Description", with: ""
  fill_in "Due on", with: ""
  find("input[type=submit]").click
end

When("I open the follow-up {string}") do |description|
  follow_up = tracked_follow_up(description)
  visit edit_workspace_contact_follow_up_path(
    follow_up.contact.workspace,
    follow_up.contact,
    follow_up
  )
end

When("I create an event called {string} with future dates") do |title|
  starts_at = 2.days.from_now
  create_event_through_form(title, starts_at, starts_at + 1.hour)
end

When("I create an event called {string} with an end time before its start time") do |title|
  starts_at = 2.days.from_now
  create_event_through_form(title, starts_at, starts_at - 1.hour)
end

When("I invite {string} to the event {string}") do |invitee_name, event_name|
  event = tracked_event_for(event_name)
  invitee = tracked_user(invitee_name)
  visit workspace_event_path(event.workspace, event)
  fill_in "Member email", with: invitee.email
  click_button "Send invitation"
end

When("I open the event {string}") do |event_name|
  event = tracked_event_for(event_name)
  visit workspace_event_path(event.workspace, event)
end

When("I accept my invitation") do
  select "Accept", from: "Response"
  click_button "Save response"
end

When("I cancel the event {string}") do |event_name|
  event = tracked_event_for(event_name)
  visit workspace_event_path(event.workspace, event)
  click_button "Cancel event"
end

When("I attempt to cancel the event {string} directly") do |event_name|
  event = tracked_event_for(event_name)
  page.driver.submit(
    :patch,
    cancel_workspace_event_path(event.workspace, event),
    {}
  )
  @direct_response_status = page.status_code
end

When("I attempt to accept the cancelled event {string} directly") do |event_name|
  event = tracked_event_for(event_name)
  invitation = Invitation.find_by!(event: event, user: @current_user)
  page.driver.submit(
    :patch,
    respond_workspace_event_invitation_path(event.workspace, event, invitation),
    { "invitation" => { "status" => "accepted" } }
  )
  @direct_response_status = page.status_code
end

Then("I should see {string}") do |text|
  raise "Expected to see #{text.inspect}" unless page.has_text?(text)
end

Then("I should not see {string}") do |text|
  raise "Expected not to see #{text.inspect}" if page.has_text?(text)
end

Then("I should not see the button {string}") do |label|
  raise "Expected button #{label.inspect} not to be present" if page.has_button?(label)
end

Then("I should receive a not found response") do
  assert_status(404)
end

Then("I should see validation errors for {string} and {string}") do |first_error, second_error|
  raise "Expected validation error #{first_error.inspect}" unless page.has_text?(first_error)
  raise "Expected validation error #{second_error.inspect}" unless page.has_text?(second_error)
end

Then("the direct cancellation of {string} should be rejected") do |event_name|
  raise "Expected the redirected event page, received HTTP #{@direct_response_status}" unless @direct_response_status == 200
  raise "Expected the creator-only alert" unless page.has_text?("Only the event creator can do that.")
  raise "The non-creator cancelled the event" if tracked_event_for(event_name).reload.cancelled?
end

Then("the cancelled invitation response should be rejected") do
  raise "Expected HTTP 422, received #{@direct_response_status}" unless @direct_response_status == 422
  raise "Expected a cancelled-event response error" unless page.has_text?("cancelled event")
end

Then("I should see the workspace-owner-only alert") do
  raise "Expected the owner-only alert" unless page.has_text?("Only the workspace owner can manage members.")
end
