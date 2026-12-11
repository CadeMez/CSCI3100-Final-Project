# Konnect

Konnect helps student groups organise contacts, private notes, follow-ups, and shared events in workspaces.

> Course demonstration for CSCI3100 at CUHK. Not an official CUHK service.

## Project overview

- **Final membership:** Cade Menezes (solo)
- **Topic:** Option F (Open topic)
- **Target users:** Students coordinating clubs and other small groups.
- **Problem:** Group information, personal contact notes, reminders, and events can be scattered across tools. Konnect brings those workflows together while keeping each group's data inside its workspace.
- **Organizations:** Workspaces are the organizations. A user can belong to multiple workspaces.
- **Roles:** A workspace owner manages its membership. Members can work with contacts and shared events. Notes and follow-ups are private to the user who created them.

## Implemented features and rules

- **Authentication:** Devise sign-in with database authentication, remember-me, and the standard validatable module. Self-registration is disabled.
- **Workspaces and membership:** Users can see workspaces they belong to. A membership has the `owner` or `member` role, and a user can only have one membership in a given workspace. Only the workspace owner can add or remove members; members are added by email address.
- **Contacts:** Workspace members can create, edit, view, search, and delete contacts. A contact requires a name. Search matches contact names or email addresses case-insensitively.
- **Private notes:** A note requires a body. Its author must belong to the contact's workspace. The contact page and note routes only show or load notes owned by the signed-in user.
- **Follow-ups:** A follow-up requires a description and due date, and its author must belong to the contact's workspace. Upcoming and overdue follow-ups are available on the dashboard. Follow-up routes only load the signed-in user's records.
- **Shared events:** Members can create events in a workspace. An event requires a title, start time, and end time; its end must be after its start, and its creator must belong to the workspace. Events can be filtered as upcoming, past, or cancelled. Workspace owners can edit or cancel any event in their workspace; members can edit, cancel, or delete only their own events.
- **Invitations:** An event creator can invite a workspace member by email. A user may only be invited to an event once. Invitation statuses are `pending`, `accepted`, and `declined`; only the invited user can respond, and a cancelled event cannot receive a response.
- **Dashboard:** Shows upcoming events created by the current user or invited to them (unless declined), plus that user's upcoming and overdue follow-ups.
- **Authorization:** Requests require sign-in. Workspace access is scoped to the current user's memberships; non-members receive a not-found response. Server-side checks enforce permissions regardless of what the UI displays.

## Runtime versions

- Ruby: `3.3.8` (from `.ruby-version`)
- Rails: `7.1.6` (from `Gemfile.lock`)
- PostgreSQL: 17 for local development; 16 in GitHub Actions CI

## Setup

Install Ruby, Bundler, and PostgreSQL first. The default local database configuration connects to `127.0.0.1`, uses `PGUSER` (default `postgres`), and reads the password from `PGPASSWORD`. Do not commit database credentials.

### Windows PowerShell

From the project directory:

```powershell
bundle install
$env:PGUSER = "postgres"
$env:PGPASSWORD = "<your-postgres-password>"
ruby bin/rails db:create
ruby bin/rails db:migrate
ruby bin/rails db:seed
ruby bin/rails server
```

Alternatively, store the local PostgreSQL password in `%APPDATA%\postgresql\pgpass.conf` so it does not need to be set in the terminal. Use a matching entry for the configured host, port, database, and user.

### macOS or Linux

From the project directory:

```sh
bundle install
export PGUSER=postgres
export PGPASSWORD='<your-postgres-password>'
ruby bin/rails db:create
ruby bin/rails db:migrate
ruby bin/rails db:seed
ruby bin/rails server
```

Alternatively, use `~/.pgpass` with a matching entry for the configured host, port, database, and user; restrict its permissions with `chmod 600 ~/.pgpass`. The seed data can be loaded again safely.

After starting the server, open `http://localhost:3000`.

## Demo accounts

All demo accounts use the password `password123`.

| Email | Workspace role |
| --- | --- |
| `owner1@example.com` | Owner, CUHK Chess Club |
| `member1@example.com` | Member, CUHK Chess Club |
| `member2@example.com` | Member, CUHK Chess Club |
| `owner2@example.com` | Owner, Hall Friends |

These are fictional demonstration accounts. Do not reuse their password for a real account.

## Tests and coverage

Run both test suites from the project directory:

```sh
bundle exec rspec
bundle exec cucumber
```

The test suites use SimpleCov. The combined report is written to `coverage/index.html`.

Latest recorded results:

- **RSpec:** 69 examples, all passing
- **Cucumber:** 10 scenarios, all passing
- **Combined line coverage:** 89.8% across both suites

## Example TDD/BDD iteration: event end time

The event rule is that the end time must be after the start time. The Cucumber scenario in `features/shared_events.feature` exercises the invalid event through the user flow:

```gherkin
Scenario: Reject an event whose end is before its start
  Given I am signed in as a member of "CUHK Chess Club"
  When I create an event called "Invalid event" with an end time before its start time
  Then I should see "Ends at must be after the start time"
```

The corresponding model example in `spec/models/event_spec.rb` checks the validation:

```ruby
it 'requires the end time to be after the start time' do
  start_time = 2.days.from_now
  event = FactoryBot.build(:event, starts_at: start_time, ends_at: start_time)

  expect(event).not_to be_valid
  expect(event.errors[:ends_at]).to be_present
end
```

The validation in `app/models/event.rb` rejects a missing or non-later end time:

```ruby
def ends_at_after_starts_at
  return if starts_at.blank? || ends_at.blank? || ends_at > starts_at

  errors.add(:ends_at, 'must be after the start time')
end
```

The model specs were written first; the initial run had 28 failing examples. The implementation was then added and the model specs passed.

## CI and deployment

- **CI:** [GitHub Actions run](<PASTE_CI_RUN_URL>)
- **Deployed app:** [Konnect on Render](<PASTE_RENDER_URL>) — the first load may take about 50 seconds on the free tier.

Replace the URL placeholders above with the relevant run and deployment URLs.

## Reused tools and AI acknowledgement

The project uses Rails, Devise, RSpec, Cucumber, Capybara, FactoryBot, DatabaseCleaner, SimpleCov, and Pico.css.

GitHub Copilot (agent mode) and Perplexity were used for scaffolding, associations, business-rule code, tests, CI, deployment configuration, and this README. All output was reviewed and tested by the author.

## Known limitations

- There is no self sign-up flow; user accounts must be provisioned outside the app.
- The app does not send email. Member and event invitations are created by matching an existing account's email address.
- Updates are not real-time; users must reload to see changes made by others.
- The free Render instance may sleep while idle, making the first request take about 50 seconds.
