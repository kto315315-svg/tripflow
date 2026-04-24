class CreateExpenses < ActiveRecord::Migration[8.1]
  def change
    create_table :expenses do |t|
      t.integer :amount
      t.string :category
      t.string :memo
      t.references :trip, null: false, foreign_key: true

      t.timestamps
    end
  end
end
