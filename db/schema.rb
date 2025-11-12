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

ActiveRecord::Schema[8.1].define(version: 2025_11_12_043345) do
  create_table "homes", force: :cascade do |t|
    t.string "address"
    t.boolean "available"
    t.datetime "created_at", null: false
    t.datetime "date_posted"
    t.integer "home_type", default: 0, null: false
    t.string "image_url"
    t.integer "num_guests"
    t.integer "owner_id", null: false
    t.decimal "price_per_night"
    t.string "state"
    t.datetime "updated_at", null: false
    t.index ["owner_id"], name: "index_homes_on_owner_id"
  end

  create_table "reviews", force: :cascade do |t|
    t.integer "author_id", null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.integer "home_id", null: false
    t.boolean "publish"
    t.integer "stars"
    t.string "title"
    t.datetime "updated_at", null: false
    t.index ["author_id"], name: "index_reviews_on_author_id"
    t.index ["home_id"], name: "index_reviews_on_home_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "first_name"
    t.string "last_name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "homes", "users", column: "owner_id"
  add_foreign_key "reviews", "homes"
  add_foreign_key "reviews", "users", column: "author_id"
end
