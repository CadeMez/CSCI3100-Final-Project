class WorkspacesController < ApplicationController
  def index
    @workspaces = current_user.workspaces.includes(:owner).order(:name)
  end

  def show
    @workspace = current_user.workspaces.find(params[:id])
    @contacts = @workspace.contacts.order(:name)
    @events = @workspace.events.order(:starts_at)
  end
end
