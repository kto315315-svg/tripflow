class LogsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip
  before_action :set_log, only: [:show, :edit, :update, :destroy]

  def new
    @log = @trip.logs.build
  end

  def create
    @log = @trip.logs.build(log_params)
    if @log.save
      redirect_to trip_path(@trip, tab: "log"), notice: "ログを投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @log.update(log_params)
      redirect_to trip_log_path(@trip, @log), notice: "更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @log.destroy
    redirect_to trip_path(@trip, tab: "log"), notice: "削除しました"
  end

  private

  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end

  def set_log
    @log = @trip.logs.find(params[:id])
  end

  def log_params
    params.require(:log).permit(:title, :body, :date, :location, :amount, :category, photos: [])
  end
end
