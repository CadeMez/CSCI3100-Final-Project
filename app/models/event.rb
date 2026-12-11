class Event < ApplicationRecord
  belongs_to :workspace
  belongs_to :creator, class_name: "User"

  has_many :invitations, dependent: :destroy
  has_many :invitees, through: :invitations, source: :user

  attribute :cancelled, :boolean, default: false

  validates :title, :starts_at, :ends_at, presence: true
  validate :ends_at_after_starts_at
  validate :creator_belongs_to_workspace

  scope :upcoming, lambda {
    where(cancelled: false)
      .where('starts_at >= ?', Time.current)
      .order(:starts_at)
  }

  def cancel!
    previous_cancelled = cancelled
    update!(cancelled: true)
  rescue ActiveRecord::RecordInvalid
    self.cancelled = previous_cancelled
    raise
  end

  private

  def ends_at_after_starts_at
    return if starts_at.blank? || ends_at.blank? || ends_at > starts_at

    errors.add(:ends_at, 'must be after the start time')
  end

  def creator_belongs_to_workspace
    return if creator.blank? || workspace.blank?
    return if creator.member_of?(workspace)

    errors.add(:creator, 'must belong to the workspace')
  end
end
