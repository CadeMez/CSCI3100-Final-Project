module AuthoredInContactWorkspace
  extend ActiveSupport::Concern

  included do
    validate :author_belongs_to_contact_workspace
  end

  private

  def author_belongs_to_contact_workspace
    return if author.blank? || contact.blank?
    return if author.member_of?(contact.workspace)

    errors.add(:author, "must belong to the contact workspace")
  end
end
