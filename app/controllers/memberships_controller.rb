class MembershipsController < ApplicationController
  before_action :set_workspace
  before_action :authorize_workspace_owner!
  before_action :set_membership, only: :destroy

  def index
    load_memberships
    @membership ||= @workspace.memberships.build(role: "member")
  end

  def create
    attributes = membership_params
    @membership = @workspace.memberships.build(role: "member")
    email = attributes[:email].to_s.strip
    @membership.user = User.find_by(email: email.downcase) if email.present?
    @membership.errors.add(:user, "could not be found") if email.present? && @membership.user.nil?
    @membership.errors.add(:user, "email is required") if email.blank?

    if @membership.save
      redirect_to workspace_memberships_path(@workspace), notice: "Member added."
    else
      load_memberships
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    if @membership.user_id == @workspace.owner_id
      redirect_to workspace_memberships_path(@workspace),
        alert: "The workspace owner's membership cannot be removed."
      return
    end

    @membership.destroy
    redirect_to workspace_memberships_path(@workspace), notice: "Member removed."
  end

  private

  def set_membership
    @membership = @workspace.memberships.find(params[:id])
  end

  def load_memberships
    @memberships = @workspace.memberships.includes(:user).order(:created_at)
  end

  def membership_params
    params.require(:membership).permit(:email)
  end
end
