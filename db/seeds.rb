users = %w[
  owner1@example.com
  member1@example.com
  member2@example.com
  owner2@example.com
].index_with do |email|
  User.find_or_create_by!(email: email) do |user|
    user.password = "password123"
  end
end
users.each_value do |user|
  user.update!(password: "password123") unless user.valid_password?("password123")
end

chess_workspace = Workspace.find_or_create_by!(name: "CUHK Chess Club") do |workspace|
  workspace.owner = users.fetch("owner1@example.com")
end
hall_workspace = Workspace.find_or_create_by!(name: "Hall Friends") do |workspace|
  workspace.owner = users.fetch("owner2@example.com")
end

[
  [chess_workspace, users.fetch("owner1@example.com"), "owner"],
  [chess_workspace, users.fetch("member1@example.com"), "member"],
  [chess_workspace, users.fetch("member2@example.com"), "member"],
  [hall_workspace, users.fetch("owner2@example.com"), "owner"]
].each do |workspace, user, role|
  Membership.find_or_create_by!(workspace: workspace, user: user) do |membership|
    membership.role = role
  end
end

contacts = {
  "Alice Chen" => Contact.find_or_create_by!(workspace: chess_workspace, name: "Alice Chen") do |contact|
    contact.email = "alice.chen@example.test"
  end,
  "Ben Wong" => Contact.find_or_create_by!(workspace: chess_workspace, name: "Ben Wong") do |contact|
    contact.email = "ben.wong@example.test"
  end,
  "Hall Friend" => Contact.find_or_create_by!(workspace: hall_workspace, name: "Hall Friend") do |contact|
    contact.email = "hall.friend@example.test"
  end
}

[
  [contacts.fetch("Alice Chen"), users.fetch("owner1@example.com"), "Discussed the club's fictional tournament plans."],
  [contacts.fetch("Alice Chen"), users.fetch("member1@example.com"), "Prefers weekend practice sessions."],
  [contacts.fetch("Ben Wong"), users.fetch("member2@example.com"), "Interested in borrowing a chess clock."]
].each do |contact, author, body|
  Note.find_or_create_by!(contact: contact, author: author, body: body)
end

[
  [contacts.fetch("Alice Chen"), users.fetch("member1@example.com"), "Share the practice schedule", 3.days.from_now.to_date],
  [contacts.fetch("Ben Wong"), users.fetch("member2@example.com"), "Ask about the tournament", 7.days.from_now.to_date],
  [contacts.fetch("Alice Chen"), users.fetch("owner1@example.com"), "Follow up on the old form", 1.day.ago.to_date]
].each do |contact, author, description, due_on|
  follow_up = FollowUp.find_or_create_by!(
    contact: contact,
    author: author,
    description: description
  ) do |new_follow_up|
    new_follow_up.due_on = due_on
  end
  follow_up.update!(due_on: due_on) unless follow_up.due_on == due_on
end

now = Time.current
events = {}
[
  ["Chess practice", users.fetch("owner1@example.com"), now + 3.days, false],
  ["Past chess meetup", users.fetch("member1@example.com"), now - 3.days, false],
  ["Cancelled club social", users.fetch("owner1@example.com"), now + 5.days, true]
].each do |title, creator, starts_at, cancelled|
  ends_at = starts_at + 2.hours
  event = Event.find_or_create_by!(workspace: chess_workspace, title: title) do |new_event|
    new_event.creator = creator
    new_event.starts_at = starts_at
    new_event.ends_at = ends_at
    new_event.cancelled = cancelled
  end
  event.update!(creator: creator, starts_at: starts_at, ends_at: ends_at, cancelled: cancelled)
  events[title] = event
end

[
  [events.fetch("Chess practice"), users.fetch("member1@example.com"), "accepted"],
  [events.fetch("Chess practice"), users.fetch("member2@example.com"), "pending"],
  [events.fetch("Past chess meetup"), users.fetch("member2@example.com"), "accepted"]
].each do |event, user, status|
  invitation = Invitation.find_or_create_by!(event: event, user: user)
  invitation.update!(status: status) unless invitation.status == status
end
