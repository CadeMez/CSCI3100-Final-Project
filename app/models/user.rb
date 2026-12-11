class User < ApplicationRecord
  devise :database_authenticatable, :rememberable, :validatable
  # :confirmable, :lockable, :trackable
  has_many :memberships, dependent: :destroy
  has_many :workspaces, through: :memberships
  has_many :owned_workspaces, class_name: "Workspace", foreign_key: :owner_id
  has_many :notes, foreign_key: :author_id
  has_many :follow_ups, foreign_key: :author_id
  has_many :created_events, class_name: "Event", foreign_key: :creator_id
  has_many :invitations, dependent: :destroy
  has_many :invited_events, through: :invitations, source: :event

  def member_of?(workspace)
    persisted? && workspace&.persisted? && memberships.exists?(workspace_id: workspace.id)
  end

  def owner_of?(workspace)
    persisted? && workspace&.persisted? && owned_workspaces.exists?(id: workspace.id)
  end
end
