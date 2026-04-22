<!-- console information -->


## 1. how to check all products.
Product.all
 

## 2. how to find particular product in Product model.
p4 = Product.find(4)
  

## 3. how to destroy that particular product.
p4.destroy
  

## 4. how to create data in table.
p3 = Product.create!(name: "Keyboard", price: 100)


## 5. how to find product by attribute.
Product.find(name:"pen")


## 6. how to show product
 p1

## 7. update operation
p1.price = 20
=> 20
p1.save
 

## 8. read operation
Product.read <!-- will write the all product and their info -->
 

 ## Commands for migration guide

 ** 1. Creating inventoryLog model and reference it with product model
 ```
bin/rails g model InventoryLog Product:references quantity:integer reason:text
```

** 2. Roll back the InventoryLog migration, then re-apply it. Verify the final state with the migrate status command.
```
rails db:migrate:down VERSION=20260421101337 
rails db:migrate:up VERSION=20260421101337 

```

** 3. 
Add a database-level constraint that prevents a product's price from being stored as zero or negative.
```
class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
end
```


** 4. Terminal output of db:migrate:status showing all UP
```
   up     20260421061155  Create products
   up     20260421061651  Create categories
   up     20260421092525  Add sku to products
   up     20260421094832  Add featured to products
   up     20260421101337  Create inventory logs
   up     20260422053651  Fill sku
```

** 5. schema.rb reflecting the final state
```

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
```