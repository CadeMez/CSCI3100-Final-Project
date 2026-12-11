require 'rails_helper'

RSpec.describe 'Authentication and workspace access', type: :request do
  include Devise::Test::IntegrationHelpers

  it 'redirects signed-out users to sign in' do
    get root_path

    expect(response).to redirect_to(new_user_session_path)
  end

  it 'returns not found when a non-member requests another workspace contacts or events' do
    user = FactoryBot.create(:user)
    workspace = FactoryBot.create(:workspace)
    contact = FactoryBot.create(:contact, workspace: workspace)
    FactoryBot.create(:event, workspace: workspace)
    sign_in user

    get workspace_contacts_path(workspace)
    expect(response).to have_http_status(:not_found)

    get workspace_events_path(workspace)
    expect(response).to have_http_status(:not_found)

    get workspace_contact_path(workspace, contact)
    expect(response).to have_http_status(:not_found)
  end
end
