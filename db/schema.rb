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

ActiveRecord::Schema[8.1].define(version: 2019_06_06_061621) do
  create_table "book_keepers", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.string "reset_password_token"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["email"], name: "index_book_keepers_on_email", unique: true
    t.index ["reset_password_token"], name: "index_book_keepers_on_reset_password_token", unique: true
  end

  create_table "books", force: :cascade do |t|
    t.string "author"
    t.datetime "created_at", precision: nil, null: false
    t.string "name"
    t.integer "no_of_copies"
    t.string "picture"
    t.datetime "updated_at", precision: nil, null: false
  end

  create_table "issue_details", force: :cascade do |t|
    t.date "act_recieved_date"
    t.integer "book_id"
    t.datetime "created_at", precision: nil, null: false
    t.date "exp_recieved_date"
    t.integer "fine"
    t.date "issue_date"
    t.integer "student_id"
    t.string "transaction_id"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["book_id", "student_id"], name: "index_issue_details_on_book_id_and_student_id"
    t.index ["book_id"], name: "index_issue_details_on_book_id"
    t.index ["student_id"], name: "index_issue_details_on_student_id"
  end

  create_table "students", force: :cascade do |t|
    t.datetime "created_at", precision: nil, null: false
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "name"
    t.datetime "remember_created_at", precision: nil
    t.datetime "reset_password_sent_at", precision: nil
    t.string "reset_password_token"
    t.datetime "updated_at", precision: nil, null: false
    t.index ["email"], name: "index_students_on_email", unique: true
    t.index ["reset_password_token"], name: "index_students_on_reset_password_token", unique: true
  end
end
