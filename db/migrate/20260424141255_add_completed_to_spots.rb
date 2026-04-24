class AddCompletedToSpots < ActiveRecord::Migration[8.1]
  def change
    add_column :spots, :completed, :boolean, default: false
  end
end
