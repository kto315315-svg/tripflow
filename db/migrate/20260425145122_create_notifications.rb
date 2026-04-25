class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.references :trip, null: false, foreign_key: true
      t.string :title
      t.string :message
      t.datetime :read_at
      t.datetime :scheduled_at

      t.timestamps
    end
  end
end
