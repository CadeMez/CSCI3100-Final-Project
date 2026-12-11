class FollowUp < ApplicationRecord
  include AuthoredInContactWorkspace

  belongs_to :contact
  belongs_to :author, class_name: "User"

  validates :description, :due_on, presence: true

  scope :upcoming, -> { where("due_on >= ?", Date.current).order(:due_on) }
  scope :overdue, -> { where("due_on < ?", Date.current) }
end
