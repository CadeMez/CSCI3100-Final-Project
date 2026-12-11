class InvitationsController < ApplicationController
  before_action :set_workspace
  before_action :set_event
  before_action :authorize_event_creator!, only: :create
  before_action :set_invitation, only: :respond

  def create
    @new_invitation = @event.invitations.build
    email = invitation_params[:email].to_s.strip
    @new_invitation.user = User.where("LOWER(users.email) = LOWER(?)", email).first if email.present?

    if @new_invitation.save
      redirect_to workspace_event_path(@workspace, @event), notice: "Invitation created."
    else
      load_event_page
      render "events/show", status: :unprocessable_entity
    end
  end

  def respond
    if @invitation.respond!(current_user, response_params[:status])
      redirect_to workspace_event_path(@workspace, @event), notice: "Invitation response saved."
    elsif @invitation.user_id != current_user.id
      redirect_to workspace_event_path(@workspace, @event), alert: "This invitation is not for you."
    else
      load_event_page
      @current_invitation = @invitation
      render "events/show", status: :unprocessable_entity
    end
  end

  private

  def set_event
    @event = @workspace.events.find(params[:event_id])
  end

  def set_invitation
    @invitation = @event.invitations.find(params[:id])
  end

  def invitation_params
    params.require(:invitation).permit(:email)
  end

  def response_params
    params.require(:invitation).permit(:status)
  end

  def load_event_page
    @invitations = @event.invitations.includes(:user).order(:created_at)
    @new_invitation ||= @event.invitations.build
    @current_invitation = @event.invitations.find_by(user_id: current_user.id)
  end
end
