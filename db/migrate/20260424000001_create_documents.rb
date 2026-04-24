class CreateDocuments < ActiveRecord::Migration[8.1]
  def change
    create_table :documents do |t|
      t.references :trip, null: false, foreign_key: true
      t.string :category, null: false
      t.string :title, null: false
      t.date :date
      t.date :end_date
      t.string :detail
      t.text :memo

      t.timestamps
    end
  end
end
