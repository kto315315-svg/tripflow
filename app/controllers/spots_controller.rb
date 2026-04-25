class SpotsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip
  before_action :set_spot, only: [ :show, :edit, :update, :destroy, :toggle ]

  def show
  end

  def index
    @spots = @trip.spots.order(:start_time)
  end

  def new
    @spot = @trip.spots.build
  end

  def create
    @spot = @trip.spots.build(spot_params)
    if @spot.save
      redirect_to trip_path(@trip, tab: "schedule"), notice: "予定を追加しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @spot.update(spot_params)
      redirect_to trip_path(@trip, tab: "schedule"), notice: "更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @spot.destroy
    redirect_to trip_path(@trip, tab: "schedule"), notice: "削除しました"
  end

  def toggle
    @spot.update(completed: !@spot.completed)
    redirect_to live_trip_path(@trip)
  end

  private

  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end

  def set_spot
    @spot = @trip.spots.find(params[:id])
  end

  def spot_params
    params.require(:spot).permit(:name, :date, :start_time, :duration, :category, :cost, :location_url)
  end
end
