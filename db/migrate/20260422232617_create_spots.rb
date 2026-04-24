class CreateSpots < ActiveRecord::Migration[8.1]
  def change
    create_table :spots do |t|
      t.string :name
      t.date :date
      t.datetime :start_time
      t.integer :duration
      t.string :category
      t.integer :cost
      t.string :location_url
      t.references :trip, null: false, foreign_key: true

      t.timestamps
    end
  end
end
