class TimelineController < ApplicationController
  before_action :authenticate_user!

  def index
    @logs = Log
      .joins(:trip)
      .where(trips: { user_id: current_user.id })
      .includes(:photos, :trip)
      .order(date: :desc, created_at: :desc)
  end
end
