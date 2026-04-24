class ExpensesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_trip
  before_action :set_expense, only: [:destroy]

  def index
    @expenses = @trip.expenses.order(created_at: :desc)
    @expense = Expense.new
  end

  def new
    @expense = Expense.new
  end

  def create
    @expense = @trip.expenses.build(expense_params)
    if @expense.save
      redirect_to trip_path(@trip, tab: "budget"), notice: "支出を記録しました！"
    else
      @expenses = @trip.expenses.order(created_at: :desc)
      render :index, status: :unprocessable_entity
    end
  end

  def destroy
    @expense.destroy
    redirect_to trip_path(@trip, tab: "budget"), notice: "削除しました"
  end

  private

  def set_trip
    @trip = current_user.trips.find(params[:trip_id])
  end

  def set_expense
    @expense = @trip.expenses.find(params[:id])
  end

  def expense_params
    params.require(:expense).permit(:amount, :category, :memo)
  end
end
