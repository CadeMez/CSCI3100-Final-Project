class Note < ApplicationRecord
  belongs_to :contact
  belongs_to :author, class_name: "User"

  validates :body, presence: true
  validate :author_belongs_to_contact_workspace

  private

  def author_belongs_to_contact_workspace
    return if author.blank? || contact.blank?
    return if author.member_of?(contact.workspace)

    errors.add(:author, 'must belong to the contact workspace')
  end
end
