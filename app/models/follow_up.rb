class FollowUp < ApplicationRecord
  belongs_to :contact
  belongs_to :author, class_name: "User"

  validates :description, :due_on, presence: true
  validate :author_belongs_to_contact_workspace

  scope :upcoming, -> { where('due_on >= ?', Date.current).order(:due_on) }
  scope :overdue, -> { where('due_on < ?', Date.current) }

  private

  def author_belongs_to_contact_workspace
    return if author.blank? || contact.blank?
    return if author.member_of?(contact.workspace)

    errors.add(:author, 'must belong to the contact workspace')
  end
end
