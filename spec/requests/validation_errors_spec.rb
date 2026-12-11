require 'rails_helper'

RSpec.describe 'Validation errors', type: :request do
  include Devise::Test::IntegrationHelpers

  let(:workspace) { FactoryBot.create(:workspace) }
  let(:member) { FactoryBot.create(:user) }

  before do
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: 'owner')
    FactoryBot.create(:membership, user: member, workspace: workspace, role: 'member')
    sign_in member
  end

  it 're-renders an invalid contact form with errors' do
    post workspace_contacts_path(workspace), params: { contact: { name: '', email: '' } }

    expect(response).to have_http_status(:unprocessable_entity)
    expect(Nokogiri::HTML(response.body).text).to include("Name can't be blank")
  end

  it 're-renders an invalid note form with errors' do
    contact = FactoryBot.create(:contact, workspace: workspace)

    post workspace_contact_notes_path(workspace, contact), params: { note: { body: '' } }

    expect(response).to have_http_status(:unprocessable_entity)
    expect(Nokogiri::HTML(response.body).text).to include("Body can't be blank")
  end

  it 're-renders an invalid event form with errors' do
    post workspace_events_path(workspace),
      params: { event: { title: '', starts_at: '', ends_at: '' } }

    expect(response).to have_http_status(:unprocessable_entity)
    body_text = Nokogiri::HTML(response.body).text
    expect(body_text).to include("Title can't be blank")
    expect(body_text).to include("Starts at can't be blank")
  end
end
