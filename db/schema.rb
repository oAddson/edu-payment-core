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

ActiveRecord::Schema[8.1].define(version: 2025_12_07_221425) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "charges", force: :cascade do |t|
    t.decimal "amount", precision: 10, scale: 2
    t.datetime "created_at", null: false
    t.date "due_date"
    t.string "payment_code"
    t.integer "payment_method"
    t.bigint "payment_plan_id", null: false
    t.integer "status"
    t.datetime "updated_at", null: false
    t.index ["payment_plan_id"], name: "index_charges_on_payment_plan_id"
  end

  create_table "cost_centers", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.datetime "updated_at", null: false
  end

  create_table "financial_responsibles", force: :cascade do |t|
    t.string "cpf_cnpj"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "payment_plans", force: :cascade do |t|
    t.bigint "cost_center_id", null: false
    t.datetime "created_at", null: false
    t.bigint "financial_responsible_id", null: false
    t.datetime "updated_at", null: false
    t.index ["cost_center_id"], name: "index_payment_plans_on_cost_center_id"
    t.index ["financial_responsible_id"], name: "index_payment_plans_on_financial_responsible_id"
  end

  create_table "payments", force: :cascade do |t|
    t.decimal "amount", precision: 10, scale: 2
    t.bigint "charge_id", null: false
    t.datetime "created_at", null: false
    t.date "payment_date"
    t.datetime "updated_at", null: false
    t.index ["charge_id"], name: "index_payments_on_charge_id"
  end

  add_foreign_key "charges", "payment_plans"
  add_foreign_key "payment_plans", "cost_centers"
  add_foreign_key "payment_plans", "financial_responsibles"
  add_foreign_key "payments", "charges"
end
