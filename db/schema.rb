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

ActiveRecord::Schema[8.0].define(version: 2026_02_12_170128) do
  create_table "formula_ingredients", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "formula_id", null: false
    t.bigint "ingredient_id", null: false
    t.decimal "amount", precision: 10, scale: 4, null: false
    t.integer "unit", null: false
    t.integer "role"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["formula_id", "ingredient_id"], name: "index_formula_ingredients_on_formula_id_and_ingredient_id", unique: true
    t.index ["formula_id"], name: "index_formula_ingredients_on_formula_id"
    t.index ["ingredient_id"], name: "index_formula_ingredients_on_ingredient_id"
  end

  create_table "formulas", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "name", null: false
    t.text "description"
    t.integer "status", default: 0, null: false
    t.decimal "total_volume_ml", precision: 10, scale: 2
    t.integer "version", default: 1, null: false
    t.bigint "parent_id"
    t.integer "ifra_category"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.index ["parent_id"], name: "fk_rails_53702f6ce5"
    t.index ["slug"], name: "index_formulas_on_slug", unique: true
    t.index ["user_id", "name"], name: "index_formulas_on_user_id_and_name"
    t.index ["user_id"], name: "index_formulas_on_user_id"
  end

  create_table "ifra_ingredients", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.string "cas_number"
    t.string "amendment", null: false
    t.string "ifra_key"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.index ["cas_number"], name: "index_ifra_ingredients_on_cas_number"
    t.index ["name"], name: "index_ifra_ingredients_on_name"
    t.index ["slug"], name: "index_ifra_ingredients_on_slug", unique: true
  end

  create_table "ifra_limits", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "ifra_ingredient_id", null: false
    t.integer "category", null: false
    t.decimal "max_percentage", precision: 8, scale: 4
    t.integer "restriction_type", default: 1, null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ifra_ingredient_id", "category"], name: "index_ifra_limits_on_ifra_ingredient_id_and_category", unique: true
    t.index ["ifra_ingredient_id"], name: "index_ifra_limits_on_ifra_ingredient_id"
  end

  create_table "ingredient_scent_notes", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "ingredient_id", null: false
    t.bigint "scent_note_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id", "scent_note_id"], name: "idx_on_ingredient_id_scent_note_id_8dd0b500c4", unique: true
    t.index ["ingredient_id"], name: "index_ingredient_scent_notes_on_ingredient_id"
    t.index ["scent_note_id"], name: "index_ingredient_scent_notes_on_scent_note_id"
  end

  create_table "ingredients", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.text "description"
    t.string "cas_number"
    t.string "supplier"
    t.integer "ingredient_type", default: 0, null: false
    t.decimal "dilution_percent", precision: 5, scale: 2, default: "100.0"
    t.decimal "specific_gravity", precision: 6, scale: 4, default: "1.0"
    t.decimal "cost_per_unit", precision: 10, scale: 2
    t.string "cost_unit", default: "ml"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "slug"
    t.index ["cas_number"], name: "index_ingredients_on_cas_number"
    t.index ["ingredient_type"], name: "index_ingredients_on_ingredient_type"
    t.index ["name"], name: "index_ingredients_on_name"
    t.index ["slug"], name: "index_ingredients_on_slug", unique: true
  end

  create_table "inventory_items", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.bigint "ingredient_id", null: false
    t.decimal "quantity", precision: 10, scale: 4, null: false
    t.integer "unit", null: false
    t.date "purchase_date"
    t.date "expiry_date"
    t.string "supplier"
    t.string "batch_number"
    t.decimal "cost", precision: 10, scale: 2
    t.string "cost_currency", default: "USD"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["ingredient_id"], name: "index_inventory_items_on_ingredient_id"
    t.index ["user_id", "ingredient_id"], name: "index_inventory_items_on_user_id_and_ingredient_id"
    t.index ["user_id"], name: "index_inventory_items_on_user_id"
  end

  create_table "scent_note_pairings", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.bigint "scent_note_id", null: false
    t.bigint "paired_note_id", null: false
    t.integer "harmony_type", default: 0, null: false
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["paired_note_id"], name: "index_scent_note_pairings_on_paired_note_id"
    t.index ["scent_note_id", "paired_note_id"], name: "index_scent_note_pairings_on_scent_note_id_and_paired_note_id", unique: true
    t.index ["scent_note_id"], name: "index_scent_note_pairings_on_scent_note_id"
  end

  create_table "scent_notes", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "name", null: false
    t.integer "scent_family", null: false
    t.integer "note_type", null: false
    t.text "description"
    t.string "cas_number"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "volatility"
    t.integer "longevity"
    t.integer "intensity"
    t.text "olfactive_profile"
    t.string "characteristics"
    t.string "synonyms"
    t.string "extraction_method"
    t.text "blending_tip"
    t.json "abc_profile"
    t.decimal "blotter_hours", precision: 10
    t.bigint "ifra_ingredient_id"
    t.string "botanical_source"
    t.string "geographic_origin"
    t.string "producer"
    t.string "slug"
    t.index ["ifra_ingredient_id"], name: "index_scent_notes_on_ifra_ingredient_id"
    t.index ["name"], name: "index_scent_notes_on_name", unique: true
    t.index ["note_type"], name: "index_scent_notes_on_note_type"
    t.index ["scent_family"], name: "index_scent_notes_on_scent_family"
    t.index ["slug"], name: "index_scent_notes_on_slug", unique: true
  end

  create_table "users", charset: "utf8mb4", collation: "utf8mb4_0900_ai_ci", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.string "username", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.boolean "workshop_access"
    t.boolean "admin"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["username"], name: "index_users_on_username", unique: true
  end

  add_foreign_key "formula_ingredients", "formulas"
  add_foreign_key "formula_ingredients", "ingredients"
  add_foreign_key "formulas", "formulas", column: "parent_id"
  add_foreign_key "formulas", "users"
  add_foreign_key "ifra_limits", "ifra_ingredients"
  add_foreign_key "ingredient_scent_notes", "ingredients"
  add_foreign_key "ingredient_scent_notes", "scent_notes"
  add_foreign_key "inventory_items", "ingredients"
  add_foreign_key "inventory_items", "users"
  add_foreign_key "scent_note_pairings", "scent_notes"
  add_foreign_key "scent_note_pairings", "scent_notes", column: "paired_note_id"
  add_foreign_key "scent_notes", "ifra_ingredients"
end
