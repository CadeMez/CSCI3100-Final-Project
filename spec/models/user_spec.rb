require 'rails_helper'

RSpec.describe User, type: :model do
  describe '#member_of?' do
    it 'returns true for a workspace the user belongs to' do
      membership = FactoryBot.create(:membership)

      expect(membership.user.member_of?(membership.workspace)).to be(true)
    end

    it 'returns false for a workspace the user does not belong to' do
      user = FactoryBot.create(:user)
      workspace = FactoryBot.create(:workspace)

      expect(user.member_of?(workspace)).to be(false)
    end
  end

  describe '#owner_of?' do
    it 'returns true for a workspace the user owns' do
      workspace = FactoryBot.create(:workspace)

      expect(workspace.owner.owner_of?(workspace)).to be(true)
    end

    it 'returns false for a workspace the user does not own' do
      user = FactoryBot.create(:user)
      workspace = FactoryBot.create(:workspace)

      expect(user.owner_of?(workspace)).to be(false)
    end
  end
end
