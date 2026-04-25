class TripsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip, only: [ :show, :edit, :update, :destroy, :live, :review, :share, :copy_text ]
  before_action :authorize_trip!, only: [ :show, :edit, :update, :destroy, :live, :review, :share, :copy_text ]

  def index
    @trips = current_user.trips.order(start_date: :asc)
  end

  def show
    @spots = @trip.spots.reorder(:date, :start_time)
    @logs = @trip.logs.order(date: :desc, created_at: :desc)
    @expenses = @trip.expenses.order(created_at: :desc)
    @expense = Expense.new
    @documents = @trip.documents
    @checklist_items = @trip.checklist_items.order(created_at: :asc)
    @checklist_item = ChecklistItem.new
  end

  def new
    @trip = Trip.new
  end

  def create
    @trip = current_user.trips.build(trip_params)
    if @trip.save
      redirect_to @trip, notice: "旅行しおりを作成しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @trip.update(trip_params)
      redirect_to @trip, notice: "更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @trip.destroy
    redirect_to trips_path, notice: "削除しました"
  end

  def live
    @today_spots = @trip.spots.where(date: Date.today).reorder(:start_time)
  end

  def review
  end

  def share
  end

  def copy_text
    text = @trip.generate_text
    render json: { text: text }
  end

  def shared
    @trip = Trip.find_by(share_token: params[:token])
    if @trip.nil?
      redirect_to root_path, alert: "このしおりは見つかりませんでした"
    end
  end

  private

  def set_trip
    @trip = Trip.find(params[:id])
  end

  def authorize_trip!
    unless @trip.user == current_user
      redirect_to trips_path, alert: "アクセスできません"
    end
  end

  def trip_params
    params.require(:trip).permit(:name, :start_date, :end_date, :budget, :pax, :cover_photo, :split_bill_enabled)
  end
end
