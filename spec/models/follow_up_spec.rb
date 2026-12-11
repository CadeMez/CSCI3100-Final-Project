require 'rails_helper'

RSpec.describe FollowUp, type: :model do
  it 'is valid when its author belongs to the contact workspace' do
    expect(FactoryBot.build(:follow_up)).to be_valid
  end

  it 'requires a contact, description, and due date' do
    follow_up = FactoryBot.build(:follow_up, contact: nil, description: nil, due_on: nil)

    expect(follow_up).not_to be_valid
    expect(follow_up.errors.attribute_names).to include(:contact, :description, :due_on)
  end

  it 'requires the author to belong to the contact workspace' do
    contact = FactoryBot.create(:contact)
    outsider = FactoryBot.create(:user)
    follow_up = FactoryBot.build(
      :follow_up,
      contact: contact,
      author: outsider,
      author_is_member: false
    )

    expect(follow_up).not_to be_valid
    expect(follow_up.errors[:author]).to be_present
  end

  describe '.upcoming' do
    it 'includes due today and later, ordered by due date' do
      later = FactoryBot.create(:follow_up, due_on: Date.current + 2.days)
      today = FactoryBot.create(:follow_up, due_on: Date.current)
      overdue = FactoryBot.create(:follow_up, due_on: Date.current - 1.day)

      expect(FollowUp.upcoming).to eq([today, later])
      expect(FollowUp.upcoming).not_to include(overdue)
    end
  end

  describe '.overdue' do
    it 'includes only follow-ups with a past due date' do
      overdue = FactoryBot.create(:follow_up, due_on: Date.current - 1.day)
      FactoryBot.create(:follow_up, due_on: Date.current)
      FactoryBot.create(:follow_up, due_on: Date.current + 1.day)

      expect(FollowUp.overdue).to contain_exactly(overdue)
    end
  end
end
