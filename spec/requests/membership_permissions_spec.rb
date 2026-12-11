require 'rails_helper'

RSpec.describe 'Membership permissions', type: :request do
  include Devise::Test::IntegrationHelpers

  let(:workspace) { FactoryBot.create(:workspace) }
  let(:owner_membership) do
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: 'owner')
  end
  let(:member) { FactoryBot.create(:user) }
  let(:member_membership) do
    FactoryBot.create(:membership, user: member, workspace: workspace, role: 'member')
  end
  let(:candidate) { FactoryBot.create(:user) }

  before do
    owner_membership
    member_membership
    sign_in member
  end

  it 'does not allow a non-owner to view or change memberships' do
    get workspace_memberships_path(workspace)
    expect(response).to redirect_to(workspace_path(workspace))

    post workspace_memberships_path(workspace),
      params: { membership: { email: candidate.email, role: 'member' } }
    expect(response).to redirect_to(workspace_path(workspace))
    expect(workspace.memberships.exists?(user_id: candidate.id)).to be(false)

    delete workspace_membership_path(workspace, owner_membership)
    expect(response).to redirect_to(workspace_path(workspace))
    expect(owner_membership.reload).to be_persisted
  end

  it "always creates new memberships as members" do
    sign_out member
    sign_in workspace.owner

    get workspace_memberships_path(workspace)
    expect(response.body).not_to include('name="membership[role]"')

    post workspace_memberships_path(workspace),
      params: { membership: { email: candidate.email.upcase, role: "owner" } }

    expect(response).to redirect_to(workspace_memberships_path(workspace))
    expect(workspace.memberships.find_by!(user: candidate).role).to eq("member")
  end

  it "does not allow the workspace owner to remove their own membership" do
    owner_membership.update!(role: "member")
    sign_out member
    sign_in workspace.owner

    delete workspace_membership_path(workspace, owner_membership)

    expect(response).to redirect_to(workspace_memberships_path(workspace))
    expect(flash[:alert]).to eq("The workspace owner's membership cannot be removed.")
    expect(owner_membership.reload).to be_persisted
  end
end
