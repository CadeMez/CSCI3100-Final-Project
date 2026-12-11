class EventsController < ApplicationController
  before_action :set_workspace
  before_action :set_event, only: [:show, :edit, :update, :destroy, :cancel]
  before_action :authorize_event_editor!, only: [:edit, :update, :cancel]
  before_action :authorize_event_creator!, only: :destroy

  def index
    events = @workspace.events
    @filter = %w[upcoming past cancelled].include?(params[:filter]) ? params[:filter] : "upcoming"
    @events = case @filter
    when "past"
      events.where(cancelled: false).where("starts_at < ?", Time.current).order(starts_at: :desc)
    when "cancelled"
      events.where(cancelled: true).order(starts_at: :desc)
    else
      Event.upcoming.where(workspace_id: @workspace.id)
    end
  end

  def show
    load_event_page
  end

  def new
    @event = @workspace.events.build(creator: current_user)
  end

  def create
    @event = @workspace.events.build(event_params)
    @event.creator = current_user

    if @event.save
      redirect_to workspace_event_path(@workspace, @event), notice: "Event created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @event.update(event_params)
      redirect_to workspace_event_path(@workspace, @event), notice: "Event updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @event.destroy
    redirect_to workspace_events_path(@workspace), notice: "Event deleted."
  end

  def cancel
    @event.cancel!
    redirect_to workspace_event_path(@workspace, @event), notice: "Event cancelled."
  rescue ActiveRecord::RecordInvalid
    render :edit, status: :unprocessable_entity
  end

  private

  def set_event
    @event = @workspace.events.find(params[:id])
  end

  def authorize_event_editor!
    return if current_user.owner_of?(@workspace) || @event.creator_id == current_user.id

    redirect_to workspace_event_path(@workspace, @event), alert: "Only the event creator can do that."
  end

  def event_params
    params.require(:event).permit(:title, :starts_at, :ends_at)
  end

  def load_event_page
    @invitations = @event.invitations.includes(:user).order(:created_at)
    @new_invitation = @event.invitations.build
    @current_invitation = @event.invitations.find_by(user_id: current_user.id)
  end
end
