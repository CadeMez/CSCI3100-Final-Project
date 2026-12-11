class DashboardController < ApplicationController
  def show
    workspace_ids = current_user.workspaces.ids

    @upcoming_events = Event.upcoming
      .where(workspace_id: workspace_ids)
      .left_joins(:invitations)
      .where(
        "events.creator_id = :user_id OR " \
        "(invitations.user_id = :user_id AND invitations.status <> :declined)",
        user_id: current_user.id,
        declined: "declined"
      )
      .distinct
      .includes(:workspace)
    @upcoming_follow_ups = current_user.follow_ups.upcoming.includes(contact: :workspace)
    @overdue_follow_ups = current_user.follow_ups.overdue.includes(contact: :workspace)
  end
end
