require 'rails_helper'

RSpec.describe Invitation, type: :model do
  it 'is valid when its user belongs to the event workspace' do
    expect(FactoryBot.build(:invitation)).to be_valid
  end

  it 'defaults to pending and accepts the supported statuses' do
    expect(FactoryBot.build(:invitation).status).to eq('pending')
    expect(FactoryBot.build(:invitation, status: 'accepted')).to be_valid
    expect(FactoryBot.build(:invitation, status: 'declined')).to be_valid
  end

  it 'rejects unsupported statuses' do
    invitation = FactoryBot.build(:invitation, status: 'maybe')

    expect(invitation).not_to be_valid
    expect(invitation.errors[:status]).to be_present
  end

  it 'requires the invited user to belong to the event workspace' do
    event = FactoryBot.create(:event)
    outsider = FactoryBot.create(:user)
    invitation = FactoryBot.build(
      :invitation,
      event: event,
      user: outsider,
      user_is_member: false
    )

    expect(invitation).not_to be_valid
    expect(invitation.errors[:user]).to be_present
  end

  it 'rejects invitations to cancelled events' do
    event = FactoryBot.create(:event, cancelled: true)
    invitation = FactoryBot.build(:invitation, event: event)

    expect(invitation).not_to be_valid
    expect(invitation.errors[:event]).to be_present
  end

  it 'prevents a user from being invited to the same event twice' do
    invitation = FactoryBot.create(:invitation)

    duplicate = FactoryBot.build(
      :invitation,
      event: invitation.event,
      user: invitation.user,
      user_is_member: false
    )

    expect(duplicate).not_to be_valid
    expect(duplicate.errors[:user_id]).to be_present
  end

  describe '#respond!' do
    it 'allows the invited user to accept' do
      invitation = FactoryBot.create(:invitation)

      expect(invitation.respond!(invitation.user, 'accepted')).to be(true)
      expect(invitation.reload.status).to eq('accepted')
    end

    it 'allows the invited user to decline' do
      invitation = FactoryBot.create(:invitation)

      expect(invitation.respond!(invitation.user, 'declined')).to be(true)
      expect(invitation.reload.status).to eq('declined')
    end

    it 'rejects a response from a different user' do
      invitation = FactoryBot.create(:invitation)
      other_user = FactoryBot.create(:user)

      expect(invitation.respond!(other_user, 'accepted')).to be(false)
      expect(invitation.errors[:base]).to be_present
    end

    it 'rejects unsupported response statuses' do
      invitation = FactoryBot.create(:invitation)

      expect(invitation.respond!(invitation.user, 'maybe')).to be(false)
      expect(invitation.errors[:status]).to be_present
    end

    it 'rejects a response after the event is cancelled' do
      invitation = FactoryBot.create(:invitation)
      invitation.event.update!(cancelled: true)

      expect(invitation.respond!(invitation.user, 'accepted')).to be(false)
      expect(invitation.errors[:base]).to be_present
    end
  end
end
