require "rails_helper"

RSpec.describe "Contact permissions", type: :request do
  include Devise::Test::IntegrationHelpers

  let(:workspace) { FactoryBot.create(:workspace) }
  let(:member) { FactoryBot.create(:user) }
  let(:contact) { FactoryBot.create(:contact, workspace: workspace) }
  let(:note) do
    FactoryBot.create(
      :note,
      contact: contact,
      author: member,
      body: "Contact note",
      author_is_member: false
    )
  end

  before do
    FactoryBot.create(:membership, user: workspace.owner, workspace: workspace, role: "owner")
    FactoryBot.create(:membership, user: member, workspace: workspace, role: "member")
    note
    sign_in member
  end

  it "does not allow a member to delete a contact or its notes" do
    delete workspace_contact_path(workspace, contact)

    expect(response).to redirect_to(workspace_contacts_path(workspace))
    expect(flash[:alert]).to eq("Only the workspace owner can delete contacts.")
    expect(contact.reload).to be_persisted
    expect(note.reload).to be_persisted
  end

  it "allows a member to create and edit contacts" do
    post workspace_contacts_path(workspace), params: { contact: { name: "New contact" } }
    created_contact = workspace.contacts.find_by!(name: "New contact")

    expect(response).to redirect_to(workspace_contact_path(workspace, created_contact))

    patch workspace_contact_path(workspace, created_contact),
      params: { contact: { name: "Updated contact" } }

    expect(response).to redirect_to(workspace_contact_path(workspace, created_contact))
    expect(created_contact.reload.name).to eq("Updated contact")
  end

  it "allows the workspace owner to delete a contact" do
    sign_out member
    sign_in workspace.owner

    delete workspace_contact_path(workspace, contact)

    expect(response).to redirect_to(workspace_contacts_path(workspace))
    expect(Contact.exists?(contact.id)).to be(false)
    expect(Note.exists?(note.id)).to be(false)
  end
end
