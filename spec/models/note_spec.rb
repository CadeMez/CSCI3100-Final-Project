require 'rails_helper'

RSpec.describe Note, type: :model do
  it 'is valid when its author belongs to the contact workspace' do
    expect(FactoryBot.build(:note)).to be_valid
  end

  it 'requires a body' do
    note = FactoryBot.build(:note, body: nil)

    expect(note).not_to be_valid
    expect(note.errors[:body]).to be_present
  end

  it 'requires the author to belong to the contact workspace' do
    contact = FactoryBot.create(:contact)
    outsider = FactoryBot.create(:user)
    note = FactoryBot.build(:note, contact: contact, author: outsider, author_is_member: false)

    expect(note).not_to be_valid
    expect(note.errors[:author]).to be_present
  end
end
