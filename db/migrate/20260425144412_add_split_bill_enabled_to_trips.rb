class AddSplitBillEnabledToTrips < ActiveRecord::Migration[8.1]
  def change
    add_column :trips, :split_bill_enabled, :boolean, default: true
  end
end
