class CreateChecklistItems < ActiveRecord::Migration[8.1]
  def change
    create_table :checklist_items do |t|
      t.string :content
      t.string :category
      t.boolean :done
      t.references :trip, null: false, foreign_key: true

      t.timestamps
    end
  end
end
