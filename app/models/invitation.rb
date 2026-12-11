class Invitation < ApplicationRecord
  belongs_to :event
  belongs_to :user

  validates :status, inclusion: { in: %w[pending accepted declined] }
  validates :user_id, uniqueness: { scope: :event_id }
  validate :user_belongs_to_event_workspace
  validate :event_is_not_cancelled

  def respond!(user, status)
    errors.clear

    unless user.present? && user == self.user
      errors.add(:base, 'only the invited user can respond')
      return false
    end

    unless %w[accepted declined].include?(status)
      errors.add(:status, 'must be accepted or declined')
      return false
    end

    if event.blank? || event.cancelled?
      errors.add(:base, 'cannot respond to an invitation for a cancelled event')
      return false
    end

    update(status: status)
  end

  private

  def user_belongs_to_event_workspace
    return if user.blank? || event.blank?
    return if user.member_of?(event.workspace)

    errors.add(:user, 'must belong to the event workspace')
  end

  def event_is_not_cancelled
    return if event.blank? || !event.cancelled?

    errors.add(:event, 'cannot be cancelled')
  end
end
