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

ActiveRecord::Schema[8.1].define(version: 2026_12_31_184322) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "appointments", force: :cascade do |t|
    t.integer "price"
    t.bigint "user_id", null: false
    t.bigint "availability_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["availability_id"], name: "index_appointments_on_availability_id"
    t.index ["user_id"], name: "index_appointments_on_user_id"
  end

  create_table "availabilities", force: :cascade do |t|
    t.date "date"
    t.time "start_time"
    t.time "end_time"
    t.boolean "available"
    t.bigint "therapist_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "current_attendance"
    t.integer "max_attendance"
    t.bigint "speciality_id"
    t.datetime "starts_at"
    t.datetime "ends_at"
    t.datetime "cancelled_at"
    t.index ["speciality_id"], name: "index_availabilities_on_speciality_id"
    t.index ["therapist_id"], name: "index_availabilities_on_therapist_id"
  end

  create_table "specialities", force: :cascade do |t|
    t.string "name"
    t.integer "default_max_attendance"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "therapist_specialities", force: :cascade do |t|
    t.bigint "therapist_id", null: false
    t.bigint "speciality_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["speciality_id"], name: "index_therapist_specialities_on_speciality_id"
    t.index ["therapist_id"], name: "index_therapist_specialities_on_therapist_id"
  end

  create_table "therapists", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.integer "role"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.index ["email"], name: "index_therapists_on_email", unique: true
    t.index ["reset_password_token"], name: "index_therapists_on_reset_password_token", unique: true
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "email"
    t.integer "phone_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "appointments", "availabilities"
  add_foreign_key "appointments", "users"
  add_foreign_key "availabilities", "specialities"
  add_foreign_key "availabilities", "therapists"
  add_foreign_key "therapist_specialities", "specialities"
  add_foreign_key "therapist_specialities", "therapists"
end
