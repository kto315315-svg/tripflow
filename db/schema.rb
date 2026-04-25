# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.1].define(version: 2026_04_25_145122) do
  create_table "active_storage_attachments", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "record_id", null: false
    t.string "record_type", null: false
    t.index ["blob_id"], name: "index_active_storage_attachments_on_blob_id"
    t.index ["record_type", "record_id", "name", "blob_id"], name: "index_active_storage_attachments_uniqueness", unique: true
  end

  create_table "active_storage_blobs", force: :cascade do |t|
    t.bigint "byte_size", null: false
    t.string "checksum"
    t.string "content_type"
    t.datetime "created_at", null: false
    t.string "filename", null: false
    t.string "key", null: false
    t.text "metadata"
    t.string "service_name", null: false
    t.index ["key"], name: "index_active_storage_blobs_on_key", unique: true
  end

  create_table "active_storage_variant_records", force: :cascade do |t|
    t.bigint "blob_id", null: false
    t.string "variation_digest", null: false
    t.index ["blob_id", "variation_digest"], name: "index_active_storage_variant_records_uniqueness", unique: true
  end

  create_table "checklist_items", force: :cascade do |t|
    t.string "category"
    t.string "content"
    t.datetime "created_at", null: false
    t.boolean "done"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_checklist_items_on_trip_id"
  end

  create_table "documents", force: :cascade do |t|
    t.string "category", null: false
    t.datetime "created_at", null: false
    t.date "date"
    t.string "detail"
    t.date "end_date"
    t.text "memo"
    t.string "title", null: false
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_documents_on_trip_id"
  end

  create_table "expenses", force: :cascade do |t|
    t.integer "amount"
    t.string "category"
    t.datetime "created_at", null: false
    t.string "memo"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_expenses_on_trip_id"
  end

  create_table "logs", force: :cascade do |t|
    t.integer "amount"
    t.text "body"
    t.string "category"
    t.datetime "created_at", null: false
    t.date "date"
    t.string "location"
    t.string "title"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_logs_on_trip_id"
  end

  create_table "notifications", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "message"
    t.datetime "read_at"
    t.datetime "scheduled_at"
    t.string "title"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["trip_id"], name: "index_notifications_on_trip_id"
    t.index ["user_id"], name: "index_notifications_on_user_id"
  end

  create_table "spots", force: :cascade do |t|
    t.string "category"
    t.boolean "completed", default: false
    t.integer "cost"
    t.datetime "created_at", null: false
    t.date "date"
    t.integer "duration"
    t.string "location_url"
    t.string "name"
    t.datetime "start_time"
    t.integer "trip_id", null: false
    t.datetime "updated_at", null: false
    t.index ["trip_id"], name: "index_spots_on_trip_id"
  end

  create_table "trips", force: :cascade do |t|
    t.integer "budget"
    t.datetime "created_at", null: false
    t.date "end_date"
    t.string "name"
    t.integer "pax"
    t.string "share_token"
    t.boolean "split_bill_enabled"
    t.date "start_date"
    t.datetime "updated_at", null: false
    t.integer "user_id", null: false
    t.index ["user_id"], name: "index_trips_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.datetime "remember_created_at"
    t.datetime "reset_password_sent_at"
    t.string "reset_password_token"
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "active_storage_attachments", "active_storage_blobs", column: "blob_id"
  add_foreign_key "active_storage_variant_records", "active_storage_blobs", column: "blob_id"
  add_foreign_key "checklist_items", "trips"
  add_foreign_key "documents", "trips"
  add_foreign_key "expenses", "trips"
  add_foreign_key "logs", "trips"
  add_foreign_key "notifications", "trips"
  add_foreign_key "notifications", "users"
  add_foreign_key "spots", "trips"
  add_foreign_key "trips", "users"
end
