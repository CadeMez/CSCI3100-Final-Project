require 'rails_helper'

RSpec.describe Membership, type: :model do
  it 'is valid with an allowed role' do
    expect(FactoryBot.build(:membership, role: 'member')).to be_valid
    expect(FactoryBot.build(:membership, role: 'owner')).to be_valid
  end

  it 'rejects roles other than owner or member' do
    membership = FactoryBot.build(:membership, role: 'admin')

    expect(membership).not_to be_valid
    expect(membership.errors[:role]).to be_present
  end

  it 'allows one membership per user and workspace' do
    expect(FactoryBot.create(:membership)).to be_persisted
  end

  it 'rejects duplicate memberships for a user and workspace' do
    membership = FactoryBot.create(:membership)
    duplicate = FactoryBot.build(
      :membership,
      user: membership.user,
      workspace: membership.workspace
    )

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:user_id]).to be_present
  end

  it 'identifies owner memberships' do
    expect(FactoryBot.build(:membership, role: 'owner').owner?).to be(true)
    expect(FactoryBot.build(:membership, role: 'member').owner?).to be(false)
  end
end
