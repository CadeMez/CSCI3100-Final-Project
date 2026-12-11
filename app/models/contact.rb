class Contact < ApplicationRecord
  belongs_to :workspace

  has_many :notes, dependent: :destroy
  has_many :follow_ups, dependent: :destroy

  validates :name, presence: true

  scope :search, lambda { |query|
    term = "%" + query.to_s + "%"
    where("contacts.name ILIKE ? OR contacts.email ILIKE ?", term, term)
  }
end
