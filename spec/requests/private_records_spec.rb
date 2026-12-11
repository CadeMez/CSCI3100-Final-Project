require 'rails_helper'

RSpec.describe 'Private notes and follow-ups', type: :request do
  include Devise::Test::IntegrationHelpers

  let(:workspace) { FactoryBot.create(:workspace) }
  let(:author) { FactoryBot.create(:user) }
  let(:other_member) { FactoryBot.create(:user) }
  let(:contact) { FactoryBot.create(:contact, workspace: workspace) }
  let(:note) do
    FactoryBot.create(
      :note,
      contact: contact,
      author: author,
      body: 'Private note content',
      author_is_member: false
    )
  end
  let(:follow_up) do
    FactoryBot.create(
      :follow_up,
      contact: contact,
      author: author,
      description: 'Private follow-up content',
      author_is_member: false
    )
  end

  before do
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: 'owner')
    FactoryBot.create(:membership, user: author, workspace: workspace, role: 'member')
    FactoryBot.create(:membership, user: other_member, workspace: workspace, role: 'member')
    note
    follow_up
    sign_in other_member
  end

  it 'hides another member’s private records from the contact and indexes' do
    get workspace_contact_path(workspace, contact)
    expect(response.body).not_to include('Private note content', 'Private follow-up content')

    get workspace_contact_notes_path(workspace, contact)
    expect(response.body).not_to include('Private note content')

    get workspace_contact_follow_ups_path(workspace, contact)
    expect(response.body).not_to include('Private follow-up content')
  end

  it 'does not allow another member to edit or update a note by direct URL' do
    get edit_workspace_contact_note_path(workspace, contact, note)
    expect(response).to have_http_status(:not_found)

    patch workspace_contact_note_path(workspace, contact, note), params: { note: { body: 'Changed' } }
    expect(response).to have_http_status(:not_found)
    expect(note.reload.body).to eq('Private note content')
  end

  it 'does not allow another member to delete a note by direct URL' do
    delete workspace_contact_note_path(workspace, contact, note)

    expect(response).to have_http_status(:not_found)
    expect(note.reload).to be_persisted
  end

  it 'does not allow another member to edit or update a follow-up by direct URL' do
    get edit_workspace_contact_follow_up_path(workspace, contact, follow_up)
    expect(response).to have_http_status(:not_found)

    patch workspace_contact_follow_up_path(workspace, contact, follow_up),
      params: { follow_up: { description: 'Changed' } }
    expect(response).to have_http_status(:not_found)
    expect(follow_up.reload.description).to eq('Private follow-up content')
  end

  it 'does not allow another member to delete a follow-up by direct URL' do
    delete workspace_contact_follow_up_path(workspace, contact, follow_up)

    expect(response).to have_http_status(:not_found)
    expect(follow_up.reload).to be_persisted
  end
end
