class Note < ApplicationRecord
  include AuthoredInContactWorkspace

  belongs_to :contact
  belongs_to :author, class_name: "User"

  validates :body, presence: true
end
