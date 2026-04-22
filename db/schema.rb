
ActiveRecord::Schema[8.1].define(version: 2026_04_22_053651) do
  create_table "categories", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "description"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "inventory_logs", force: :cascade do |t|
    t.integer "Product_id", null: false
    t.datetime "created_at", null: false
    t.integer "quantity"
    t.text "reason"
    t.datetime "updated_at", null: false
    t.index ["Product_id"], name: "index_inventory_logs_on_Product_id"
  end

  create_table "products", force: :cascade do |t|
    t.boolean "active"
    t.datetime "created_at", null: false
    t.boolean "featured", default: false, null: false
    t.string "name"
    t.decimal "price"
    t.string "sku", null: false
    t.integer "stock_count"
    t.datetime "updated_at", null: false
    t.index ["sku"], name: "index_products_on_sku", unique: true
  end

  add_foreign_key "inventory_logs", "Products"
end
