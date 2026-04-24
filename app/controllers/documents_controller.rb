class DocumentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip

  def new
    @document = @trip.documents.build
  end

  def create
    @document = @trip.documents.build(document_params)
    if @document.save
      redirect_to trip_path(@trip, tab: "info"), notice: "情報を追加しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @trip.documents.find(params[:id]).destroy
    redirect_to trip_path(@trip, tab: "info"), notice: "削除しました"
  end

  private

  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end

  def document_params
    params.require(:document).permit(:category, :title, :date, :end_date, :detail, :memo)
  end
end
