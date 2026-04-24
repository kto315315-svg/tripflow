class ChecklistItemsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip
  before_action :set_checklist_item, only: [:update, :destroy]

  def index
    @checklist_items = @trip.checklist_items.order(created_at: :asc)
    @checklist_item = ChecklistItem.new
  end

  def create
    @checklist_item = @trip.checklist_items.build(checklist_item_params)
    if @checklist_item.save
      redirect_to trip_path(@trip, tab: "info"), notice: "項目を追加しました！"
    else
      @checklist_items = @trip.checklist_items.order(created_at: :asc)
      render :index, status: :unprocessable_entity
    end
  end

  def update
    @checklist_item.update(checklist_item_params)
    redirect_to trip_path(@trip, tab: "info")
  end

  def destroy
    @checklist_item.destroy
    redirect_to trip_path(@trip, tab: "info"), notice: "削除しました"
  end

  private

  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end

  def set_checklist_item
    @checklist_item = @trip.checklist_items.find(params[:id])
  end

  def checklist_item_params
    params.require(:checklist_item).permit(:content, :category, :done)
  end
end