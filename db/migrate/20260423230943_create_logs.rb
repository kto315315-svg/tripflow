class CreateLogs < ActiveRecord::Migration[8.1]
  def change
    create_table :logs do |t|
      t.string :title
      t.text :body
      t.date :date
      t.string :location
      t.integer :amount
      t.string :category
      t.references :trip, null: false, foreign_key: true

      t.timestamps
    end
  end
end
