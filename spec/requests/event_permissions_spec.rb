require 'rails_helper'

RSpec.describe 'Event permissions', type: :request do
  include Devise::Test::IntegrationHelpers

  let(:workspace) { FactoryBot.create(:workspace) }
  let(:creator) { FactoryBot.create(:user) }
  let(:member) { FactoryBot.create(:user) }
  let(:event) { FactoryBot.create(:event, workspace: workspace, creator: creator) }

  before do
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: 'owner')
    FactoryBot.create(:membership, user: creator, workspace: workspace, role: 'member')
    FactoryBot.create(:membership, user: member, workspace: workspace, role: 'member')
    event
    sign_in member
  end

  it 'does not allow a non-creator to edit an event' do
    get edit_workspace_event_path(workspace, event)

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(flash[:alert]).to be_present
  end

  it 'does not allow a non-creator to update an event' do
    patch workspace_event_path(workspace, event), params: { event: { title: 'Changed' } }

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(event.reload.title).not_to eq('Changed')
  end

  it 'does not allow a member to cancel another member’s event' do
    patch cancel_workspace_event_path(workspace, event)

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(flash[:alert]).to eq('Only the event creator can do that.')
    expect(event.reload.cancelled).to be(false)
  end

  it 'allows the workspace owner to edit a member’s event' do
    sign_out member
    sign_in workspace.owner

    patch workspace_event_path(workspace, event), params: { event: { title: 'Updated by owner' } }

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(event.reload.title).to eq('Updated by owner')
  end

  it 'allows the workspace owner to cancel a member’s event' do
    sign_out member
    sign_in workspace.owner

    patch cancel_workspace_event_path(workspace, event)

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(flash[:notice]).to eq('Event cancelled.')
    expect(event.reload.cancelled).to be(true)
  end

  it 'returns not found when another workspace owner attempts to cancel the event' do
    other_workspace = FactoryBot.create(:workspace)
    FactoryBot.create(
      :membership,
      user: other_workspace.owner,
      workspace: other_workspace,
      role: 'owner'
    )
    sign_out member
    sign_in other_workspace.owner

    patch cancel_workspace_event_path(workspace, event)

    expect(response).to have_http_status(:not_found)
    expect(event.reload.cancelled).to be(false)
  end

  it 'does not allow a non-creator to invite someone to an event' do
    invitee = FactoryBot.create(:user)

    post workspace_event_invitations_path(workspace, event),
      params: { invitation: { email: invitee.email } }

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(event.invitations).to be_empty
  end

  it 'finds an invitee when the submitted email uses different casing' do
    sign_out member
    sign_in creator

    post workspace_event_invitations_path(workspace, event),
      params: { invitation: { email: member.email.upcase } }

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(event.invitations.find_by!(user: member).status).to eq("pending")
  end

  it 'does not allow a non-invited member to respond to an invitation' do
    invitee = FactoryBot.create(:user)
    FactoryBot.create(:membership, user: invitee, workspace: workspace, role: 'member')
    invitation = FactoryBot.create(:invitation, event: event, user: invitee, user_is_member: false)

    patch respond_workspace_event_invitation_path(workspace, event, invitation),
      params: { invitation: { status: 'accepted' } }

    expect(response).to redirect_to(workspace_event_path(workspace, event))
    expect(invitation.reload.status).to eq('pending')
  end

  it 'does not allow anyone to respond to an invitation for a cancelled event' do
    invitee = FactoryBot.create(:user)
    FactoryBot.create(:membership, user: invitee, workspace: workspace, role: 'member')
    invitation = FactoryBot.create(:invitation, event: event, user: invitee, user_is_member: false)
    event.update!(cancelled: true)
    sign_in invitee

    patch respond_workspace_event_invitation_path(workspace, event, invitation),
      params: { invitation: { status: 'accepted' } }

    expect(response).to have_http_status(:unprocessable_entity)
    expect(response.body).to include('cancelled')
    expect(invitation.reload.status).to eq('pending')
  end
end
