require 'rails_helper'

RSpec.describe Contact, type: :model do
  it 'is valid with a name' do
    expect(FactoryBot.build(:contact)).to be_valid
  end

  it 'requires a name' do
    contact = FactoryBot.build(:contact, name: nil)

    expect(contact).not_to be_valid
    expect(contact.errors[:name]).to be_present
  end

  describe '.search' do
    it 'matches name and email without regard to case' do
      name_match = FactoryBot.create(:contact, name: 'Ada Lovelace', email: 'ada@example.test')
      email_match = FactoryBot.create(:contact, name: 'Grace Hopper', email: 'grace@EXAMPLE.TEST')

      expect(Contact.search('ADA')).to include(name_match)
      expect(Contact.search('example.test')).to include(name_match, email_match)
    end

    it 'returns no contacts for a non-matching query' do
      FactoryBot.create(:contact, name: 'Ada Lovelace', email: 'ada@example.test')

      expect(Contact.search('no-such-contact')).to be_empty
    end
  end
end
