class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :workspace

  validates :role, inclusion: { in: %w[owner member] }
  validates :user_id, uniqueness: { scope: :workspace_id }

  def owner?
    role == "owner"
  end
end
