class FollowUpsController < ApplicationController
  before_action :set_workspace
  before_action :set_contact
  before_action :set_follow_up, only: [:edit, :update, :destroy]

  def index
    load_follow_ups
    @follow_up = current_user.follow_ups.build(contact: @contact)
  end

  def create
    @follow_up = current_user.follow_ups.build(follow_up_params)
    @follow_up.contact = @contact

    if @follow_up.save
      redirect_to workspace_contact_follow_ups_path(@workspace, @contact), notice: "Follow-up created."
    else
      load_follow_ups
      render :index, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @follow_up.update(follow_up_params)
      redirect_to workspace_contact_follow_ups_path(@workspace, @contact), notice: "Follow-up updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @follow_up.destroy
    redirect_to workspace_contact_follow_ups_path(@workspace, @contact), notice: "Follow-up deleted."
  end

  private

  def set_contact
    @contact = @workspace.contacts.find(params[:contact_id])
  end

  def set_follow_up
    @follow_up = current_user.follow_ups.where(contact_id: @contact.id).find(params[:id])
  end

  def load_follow_ups
    @follow_ups = current_user.follow_ups.where(contact_id: @contact.id).order(due_on: :asc)
  end

  def follow_up_params
    params.require(:follow_up).permit(:description, :due_on)
  end
end
