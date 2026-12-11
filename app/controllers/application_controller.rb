class ApplicationController < ActionController::Base
  before_action :authenticate_user!
  rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

  private

  def render_not_found
    render file: Rails.root.join("public/404.html"), status: 404, layout: false
  end

  def set_workspace
    @workspace = current_user.workspaces.find(params[:workspace_id])
  end

  def authorize_workspace_owner!
    return if current_user.owner_of?(@workspace)

    redirect_to workspace_path(@workspace), alert: "Only the workspace owner can manage members."
  end

  def authorize_event_creator!
    return if @event.creator_id == current_user.id

    redirect_to workspace_event_path(@workspace, @event), alert: "Only the event creator can do that."
  end
end
