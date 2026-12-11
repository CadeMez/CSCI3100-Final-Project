class Workspace < ApplicationRecord
  belongs_to :owner, class_name: "User"

  has_many :memberships, dependent: :destroy
  has_many :members, through: :memberships, source: :user
  has_many :contacts, dependent: :destroy
  has_many :events, dependent: :destroy
end
