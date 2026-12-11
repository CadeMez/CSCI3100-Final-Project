require 'rails_helper'

RSpec.describe 'Dashboard', type: :request do
  include Devise::Test::IntegrationHelpers

  it 'shows created and non-declined invited events with upcoming and overdue follow-ups' do
    user = FactoryBot.create(:user)
    workspace = FactoryBot.create(:workspace)
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: 'owner')
    FactoryBot.create(:membership, user: user, workspace: workspace, role: 'member')

    created_event = FactoryBot.create(:event, workspace: workspace, creator: user, title: 'Created event')
    invited_creator = FactoryBot.create(:user)
    FactoryBot.create(:membership, user: invited_creator, workspace: workspace, role: 'member')
    invited_event = FactoryBot.create(:event, workspace: workspace, creator: invited_creator, title: 'Invited event')
    declined_event = FactoryBot.create(:event, workspace: workspace, creator: invited_creator, title: 'Declined event')
    cancelled_event = FactoryBot.create(
      :event,
      workspace: workspace,
      creator: user,
      title: 'Cancelled event',
      cancelled: true
    )
    FactoryBot.create(:invitation, event: invited_event, user: user, user_is_member: false)
    declined_invitation = FactoryBot.create(:invitation, event: declined_event, user: user, user_is_member: false)
    declined_invitation.update!(status: 'declined')

    contact = FactoryBot.create(:contact, workspace: workspace)
    upcoming_follow_up = FactoryBot.create(
      :follow_up,
      contact: contact,
      author: user,
      description: 'Upcoming follow-up'
    )
    overdue_follow_up = FactoryBot.create(
      :follow_up,
      contact: contact,
      author: user,
      description: 'Overdue follow-up',
      due_on: Date.current - 1.day
    )

    sign_in user
    get root_path

    expect(response).to have_http_status(:ok)
    expect(response.body).to include(created_event.title, invited_event.title)
    expect(response.body).not_to include(declined_event.title, cancelled_event.title)
    expect(response.body).to include(upcoming_follow_up.description, overdue_follow_up.description)
  end
end
