password = "password123"

workspace_data = [
  {
    name: "CUHK Chess Club",
    owner_email: "owner1@example.com",
    member_emails: %w[member1@example.com member2@example.com],
    contacts: [
      ["Alice Chen", "Tournament organizer; prefers weekend practice."],
      ["Ben Wong", "Keeps a collection of vintage chess clocks."],
      ["Mei Lin", "First-year student; interested in beginner lessons."],
      ["Daniel Wu", "Enjoys rapid games after afternoon lectures."],
      ["Chloe Lau", "Can help welcome new players at club night."],
      ["Ethan Ho", "Practicing openings for the inter-college league."]
    ],
    follow_up_descriptions: [
      "Share the practice schedule",
      "Confirm tournament pairings",
      "Ask about the chess clock",
      "Return the borrowed chess set",
      "Invite players to the endgame workshop",
      "Check the club room booking"
    ],
    events: [
      ["Chess practice", :upcoming, 3, 17, 0],
      ["Tournament strategy night", :upcoming, 10, 18, 1],
      ["Friday blitz night", :past, -4, 17, 2],
      ["Club social", :cancelled, 7, 18, 0]
    ]
  },
  {
    name: "Hall Friends",
    owner_email: "owner2@example.com",
    member_emails: %w[hall1@example.com hall2@example.com hall3@example.com],
    contacts: [
      ["Amelia Grant", "Hall floor representative; likes board games."],
      ["Grace Leung", "Helps coordinate shared kitchen clean-ups."],
      ["Jason Yip", "Usually available for evening study sessions."],
      ["Tina Fong", "Collects suggestions for low-cost hall activities."],
      ["Marcus Ho", "Can help reserve the common room."],
      ["Nora Cheng", "Prefers vegetarian options at group dinners."],
      ["Oscar Lam", "Interested in joining the hall football team."]
    ],
    follow_up_descriptions: [
      "Book Sai Kung BBQ pit",
      "Ask about hall formal dinner tickets",
      "Confirm the common room reservation",
      "Share the floor meeting notes",
      "Ask about the floor activity fund",
      "Collect BBQ dietary preferences"
    ],
    events: [
      ["Sai Kung BBQ", :upcoming, 3, 17, 0],
      ["High Table Dinner", :upcoming, 11, 18, 1],
      ["Hall movie night", :past, -5, 19, 2],
      ["Board game evening", :cancelled, 6, 18, 0],
      ["Hall formal dinner", :upcoming, 14, 18, 2]
    ]
  },
  {
    name: "CUHK Rowing Club",
    owner_email: "rowing.owner@example.com",
    member_emails: %w[rowing1@example.com rowing2@example.com rowing3@example.com],
    contacts: [
      ["Rowan Pike", "Coxswain; prefers WhatsApp for early starts."],
      ["Ellis Ford", "Novice rower; borrows spare gloves."],
      ["Tessa Shore", "Keeps the boat-maintenance checklist."],
      ["Milo Creek", "Available for weekend water-safety practice."],
      ["Nia Brooks", "Prefers training plans sent the night before."]
    ],
    follow_up_descriptions: [
      "Return borrowed oar gloves",
      "Check the launch roster",
      "Confirm regatta seat assignments",
      "Ask about boat maintenance weekend",
      "Pack the spare life jackets",
      "Confirm the boathouse key pickup"
    ],
    events: [
      ["Morning erg session", :upcoming, 3, 6, 0],
      ["Regatta prep briefing", :upcoming, 10, 7, 1],
      ["Boathouse clean-up", :past, -4, 9, 2],
      ["Lakeside social", :cancelled, 7, 16, 0]
    ]
  },
  {
    name: "Toastmasters CUHK",
    owner_email: "toastmasters.owner@example.com",
    member_emails: %w[toastmasters1@example.com toastmasters2@example.com toastmasters3@example.com toastmasters4@example.com],
    contacts: [
      ["Mara Bell", "Speech coach; gives concise, encouraging feedback."],
      ["Theo Finch", "Enjoys spontaneous Table Topics rounds."],
      ["Lina Park", "Prefers to rehearse opening remarks in advance."],
      ["Hugo Wells", "Can bring a timer to the next meeting."],
      ["Anya Cole", "Interested in joining the evaluation team."],
      ["Felix Ward", "Usually free after evening tutorials."],
      ["Remy Hart", "Collects ideas for short practice speeches."],
      ["Sora Miles", "Can help welcome first-time speakers."],
      ["Inez Shaw", "Enjoys giving thoughtful feedback after speeches."]
    ],
    follow_up_descriptions: [
      "Send Toastmasters speech feedback",
      "Share Table Topics prompts",
      "Prepare the next meeting agenda",
      "Check the projector booking",
      "Check the evaluation slips",
      "Reserve the speech practice room"
    ],
    events: [
      ["Toastmasters Table Topics", :upcoming, 4, 18, 0],
      ["Speechcraft showcase", :upcoming, 12, 19, 1],
      ["Club practice meeting", :past, -5, 18, 2],
      ["Guest speaker evening", :cancelled, 8, 18, 0]
    ]
  },
  {
    name: "Shaw College Hall Committee",
    owner_email: "shaw.owner@example.com",
    member_emails: %w[shaw1@example.com shaw2@example.com shaw3@example.com],
    contacts: [
      ["Ivy Lau", "Helps coordinate hall dining-room reservations."],
      ["Owen Yip", "Can collect ticket counts for formal dinner."],
      ["Chloe Mak", "Interested in planning low-waste events."],
      ["Jasper Fong", "Usually available to set up the common room."],
      ["Ruby Chan", "Keeps a list of student activity suggestions."],
      ["Ethan Lam", "Can help with the hall notice board."]
    ],
    follow_up_descriptions: [
      "Book Sai Kung BBQ pit",
      "Ask about hall formal dinner tickets",
      "Confirm the common room setup",
      "Review the committee notice board",
      "Confirm dining hall seating count",
      "Collect committee volunteer names"
    ],
    events: [
      ["Shaw High Table", :upcoming, 5, 18, 0],
      ["Hall committee planning night", :upcoming, 12, 19, 1],
      ["Orientation briefing", :past, -6, 17, 2],
      ["Common room movie night", :cancelled, 8, 19, 0],
      ["College service day", :upcoming, 14, 17, 3],
      ["Volunteer sign-up", :past, -2, 18, 1]
    ]
  },
  {
    name: "CUHK Debate Society",
    owner_email: "debate.owner@example.com",
    member_emails: %w[debate1@example.com debate2@example.com debate3@example.com owner1@example.com],
    contacts: [
      ["Ada Leung", "Speaker coach; likes clear case outlines."],
      ["Felix Cheng", "Interested in cross-examination practice."],
      ["Mira Ng", "Can help judge novice rounds."],
      ["Jason Lau", "Prefers motions shared a few days early."],
      ["Nina Wong", "Collects notes from inter-college debates."],
      ["Oliver Mak", "Usually available for evening practice."],
      ["Zoe Chan", "Interested in adjudication workshops."],
      ["Leo Kwan", "Can help time speeches at the next round."]
    ],
    follow_up_descriptions: [
      "Send mock debate feedback",
      "Share the motion brief",
      "Confirm judge availability",
      "Book the debate practice room",
      "Check the speaking order",
      "Send adjudication notes"
    ],
    events: [
      ["Mock debate vs Chung Chi", :upcoming, 4, 18, 0],
      ["Adjudication workshop", :upcoming, 11, 17, 1],
      ["Motion review", :past, -5, 18, 2],
      ["Inter-college debate", :cancelled, 9, 18, 0],
      ["Novice debate clinic", :upcoming, 7, 17, 3]
    ]
  },
  {
    name: "CUHK Exchange Friends",
    owner_email: "exchange.owner@example.com",
    member_emails: %w[exchange1@example.com exchange2@example.com exchange3@example.com member1@example.com],
    contacts: [
      ["Sophie Martin", "Exchange from Toronto; vegetarian."],
      ["Noah Patel", "Exchange from Melbourne; enjoys campus hikes."],
      ["Emma Brooks", "Exchange from Bristol; prefers cycling around campus."],
      ["Daniel Kim", "Exchange from Seoul; interested in local food tours."],
      ["Ava Chen", "Exchange from Vancouver; can help with orientation."],
      ["Liam Wright", "Exchange from Edinburgh; enjoys board game nights."],
      ["Maya Ali", "Exchange from Wellington; prefers small group outings."]
    ],
    follow_up_descriptions: [
      "Ask about the campus welcome walk",
      "Share the exchange student guide",
      "Confirm potluck dietary needs",
      "Check the Lamma Island hike plans",
      "Ask about the travel card pickup",
      "Share weekend transit tips"
    ],
    events: [
      ["Lamma Island hike", :upcoming, 5, 9, 0],
      ["Exchange welcome potluck", :upcoming, 12, 18, 1],
      ["Past campus tour", :past, -4, 10, 2],
      ["Cancelled museum visit", :cancelled, 8, 14, 0]
    ]
  }
]

account_emails = [
  "owner1@example.com",
  "member1@example.com",
  "member2@example.com",
  "owner2@example.com"
] + workspace_data.flat_map { |data| [data[:owner_email], *data[:member_emails]] }

users = account_emails.uniq.to_h do |email|
  user = User.find_or_create_by!(email: email) do |new_user|
    new_user.password = password
  end
  user.update!(password: password) unless user.valid_password?(password)
  [email, user]
end

note_bodies = [
  "Met at orientation; studying computer science and interested in the next group outing.",
  "Owes me $50 for ferry tickets; follow up before the weekend.",
  "Prefers afternoon meetups and asked for the schedule in advance.",
  "Offered to help organize the next event."
]
follow_up_offsets = [3, 11, -2, -8, 6, -5]
invitation_statuses = %w[pending accepted declined]
now = Time.current

workspace_data.each_with_index do |data, workspace_index|
  owner = users.fetch(data[:owner_email])
  workspace = Workspace.find_or_create_by!(name: data[:name]) do |new_workspace|
    new_workspace.owner = owner
  end
  workspace.update!(owner: owner) unless workspace.owner_id == owner.id
  workspace.contacts.where.not(name: data[:contacts].map(&:first)).destroy_all
  workspace.events.where.not(title: data[:events].map(&:first)).destroy_all

  members = [[owner, "owner"]] + data[:member_emails].map { |email| [users.fetch(email), "member"] }
  members.each do |user, role|
    membership = Membership.find_or_create_by!(workspace: workspace, user: user) do |new_membership|
      new_membership.role = role
    end
    membership.update!(role: role) unless membership.role == role
  end

  workspace_slug = data[:name].downcase.gsub(/[^a-z0-9]+/, ".").gsub(/\A\.|\.\z/, "")
  contacts = data[:contacts].each_with_index.map do |(name, details), contact_index|
    email_name = name.downcase.gsub(/[^a-z0-9]+/, ".").gsub(/\A\.|\.\z/, "")
    email = "#{email_name}.#{workspace_slug}@example.com"
    phone = format("+1-202-555-%04d", 100 + workspace_index * 8 + contact_index)

    contact = Contact.find_or_create_by!(workspace: workspace, name: name) do |new_contact|
      new_contact.email = email
      new_contact.phone = phone
      new_contact.details = details
    end
    contact.update!(email: email, phone: phone, details: details)
    contact
  end

  members.each_with_index do |(author, _role), member_index|
    2.times do |note_index|
      body = note_bodies[(member_index + note_index) % note_bodies.length]
      contact = contacts[(member_index * 2 + note_index) % contacts.length]
      Note.find_or_create_by!(contact: contact, author: author, body: body)
    end

    follow_up_count = 4 + member_index % 3
    data[:follow_up_descriptions].first(follow_up_count).each_with_index do |description, follow_up_index|
      contact = contacts[(member_index + follow_up_index * 2) % contacts.length]
      due_on = Date.current + follow_up_offsets.fetch(follow_up_index)
      follow_up = FollowUp.find_or_create_by!(
        contact: contact,
        author: author,
        description: description
      ) do |new_follow_up|
        new_follow_up.due_on = due_on
      end
      follow_up.update!(due_on: due_on) unless follow_up.due_on == due_on
    end
  end

  events = data[:events].map do |title, timing, day_offset, hour, creator_index|
    creator = members.fetch(creator_index).first
    starts_at = (now + day_offset.days).change(hour: hour, min: 0, sec: 0)
    ends_at = starts_at + 90.minutes
    cancelled = timing == :cancelled

    event = Event.find_or_create_by!(workspace: workspace, title: title) do |new_event|
      new_event.creator = creator
      new_event.starts_at = starts_at
      new_event.ends_at = ends_at
      new_event.cancelled = cancelled
    end
    event.update!(
      creator: creator,
      starts_at: starts_at,
      ends_at: ends_at,
      cancelled: cancelled
    )
    [event, timing]
  end

  upcoming_index = 0
  events.each do |event, timing|
    next unless timing == :upcoming

    invitees = members.map(&:first).reject { |user| user.id == event.creator_id }
    invitees.each_with_index do |user, invitee_index|
      status = invitation_statuses[(upcoming_index + invitee_index) % invitation_statuses.length]
      invitation = Invitation.find_or_create_by!(event: event, user: user)
      invitation.update!(status: status) unless invitation.status == status
    end
    upcoming_index += 1
  end
end

puts "Seed summary:"
puts "  Users: #{User.count}"
puts "  Workspaces: #{Workspace.count}"
puts "  Memberships: #{Membership.count}"
puts "  Contacts: #{Contact.count}"
puts "  Notes: #{Note.count}"
puts "  Follow-ups: #{FollowUp.count}"
puts "  Events: #{Event.count}"
puts "  Invitations: #{Invitation.count}"

# Demo accounts (password for all: password123)
# | Email | Workspace and role |
# | --- | --- |
# | owner1@example.com | CUHK Chess Club (owner); CUHK Debate Society (member) |
# | member1@example.com | CUHK Chess Club (member); CUHK Exchange Friends (member) |
# | member2@example.com | CUHK Chess Club (member) |
# | owner2@example.com | Hall Friends (owner) |
# | hall1@example.com | Hall Friends (member) |
# | hall2@example.com | Hall Friends (member) |
# | hall3@example.com | Hall Friends (member) |
# | rowing.owner@example.com | CUHK Rowing Club (owner) |
# | rowing1@example.com | CUHK Rowing Club (member) |
# | rowing2@example.com | CUHK Rowing Club (member) |
# | rowing3@example.com | CUHK Rowing Club (member) |
# | toastmasters.owner@example.com | Toastmasters CUHK (owner) |
# | toastmasters1@example.com | Toastmasters CUHK (member) |
# | toastmasters2@example.com | Toastmasters CUHK (member) |
# | toastmasters3@example.com | Toastmasters CUHK (member) |
# | toastmasters4@example.com | Toastmasters CUHK (member) |
# | shaw.owner@example.com | Shaw College Hall Committee (owner) |
# | shaw1@example.com | Shaw College Hall Committee (member) |
# | shaw2@example.com | Shaw College Hall Committee (member) |
# | shaw3@example.com | Shaw College Hall Committee (member) |
# | debate.owner@example.com | CUHK Debate Society (owner) |
# | debate1@example.com | CUHK Debate Society (member) |
# | debate2@example.com | CUHK Debate Society (member) |
# | debate3@example.com | CUHK Debate Society (member) |
# | exchange.owner@example.com | CUHK Exchange Friends (owner) |
# | exchange1@example.com | CUHK Exchange Friends (member) |
# | exchange2@example.com | CUHK Exchange Friends (member) |
# | exchange3@example.com | CUHK Exchange Friends (member) |
