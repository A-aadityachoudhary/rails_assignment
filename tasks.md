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


## validations
** 1.
Validate Product name (must exist, length between 2 and 100 characters), price (must exist and be greater than zero), stock_count (whole number, cannot be negative), and sku (must exist and be unique regardless of case).
**
```
class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
    validates :name, presence: true, length: {in 2..100}
    validates :stock_count, numericality:{greater_than_or_equal_to: 0 }
end

class AddSkuToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :sku, :string, null: false
    add_index :products, :sku, unique: true
   
  end
end
```

** 2. 
Create a Customer model with email, first_name, last_name, phone, and sms_opt_in. Validate email presence, uniqueness, and correct format.
**
```
bin/rails g model Customer first_name:string last_name:string phone:integer email:string sms_opt_in:integer

class Customer < ApplicationRecord
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
end

```


** 3. 
Write a custom validation method on Product that rejects any name containing the word 'discontinued'.
**
```
validate :name_validation

    def name_validation
        errors.add(:name, "is not valid") if name=="discontinued"
    end
```

** 4.
Make phone required on Customer, but only when sms_opt_in is true.
**
```
validate :phone_validation
    
    def phone_validation
        
        errors.add(:phone, "- this number is not valid") unless sms_opt_in.present?
    end
```

** 5.
In the console, try saving records that violate each rule and inspect the resulting error messages.
**
```
after_validation :log_errors
def log_errors
      if errors.any?
        Rails.logger.error("Validation failed: #{errors.full_messages.join(', ')}")
      end
    end

```

** 6.
Updated Product and Customer model files
**
```
##product.rb##
class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
    validates :name, presence: true, length: {in: 2..100}
    validates :stock_count, numericality:{greater_than_or_equal_to: 0 }
    validate :name_validation

    def name_validation
        errors.add(:name, "is not valid") if name=="discontinued"
    end
end
 
 ##customer.rb
 class Customer < ApplicationRecord
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validate :phone_validation
    after_validation :log_errors
    
    def phone_validation
        errors.add("#{phone} this number is not valid, otp must required") unless sms_opt_in.present?
    end
    
    def log_errors
      if errors.any?
        Rails.logger.error("Validation failed: #{errors.full_messages.join(', ')}")
      end
    end
end
```

** 7.
Console output showing errors.full_messages for two different invalid records
**
```
p1  = Product.create(name:"discontinued", price:12, stock_count:12, active:true, sku:"jkldsf")
=> false
p1.errors.full_messages
=> ["Name is not valid"]



c1 = Customer.create(first_name:"aaditya11sd2", last_name:"choudhary123d11a1", email:"aadityaa@gmail.com", phone:1920384888)
c1.errors.full_messages
=> ["Email has already been taken", "Phone - this number is not valid"]
```


## callbacks

**1.
Before a new product is validated, automatically generate a SKU in the format PRD-XXXXXX if none was provided.**
```
before_validation :set_sku, on: :create
def set_sku
        return if sku.present?
        self.sku = "PROD-#{SecureRandom.hex(4)}"
    end
```

**2.
Before any save, detect whether the price has changed and if so, write a PriceHistory record capturing the old and new values.**
```
before_save :price_history 
def price_history
        if price_changed?
            puts "old value - #{price_was}, new value - #{price}"
        end
    end
```

**3.
After a successful update, detect whether stock_count changed and write an InventoryLog recording the difference.**
```
after_update :inventory_track
def inventory_track
        if previous_changes.key?("stock_count")
            puts "old value - #{stock_count_previously_was}, new value - #{stock_count}, difference = #{stock_count_previously_was - stock_count}"
        end
    end
```

**4.
Prevent a product from being deleted if it still has stock. The deletion should be blocked and the reason should be accessible through the errors object.**
```
before_destroy :check_stock
def check_stock
        if stock_count>0
            raise "product can't be deleted cause it is in stock."
        end
    end
```

**5.
Add a callback that fires after the database transaction is fully committed (not just after save). Stub it with a log message and write a comment explaining why the timing difference matters.**
```
after_commit { Rails.logger.info("timming difference help in figuring out which product is created at when.Easy to search.") }
```

## associations
**1.
Set up the full order chain: Customer → Order → OrderItem → Product. Add the correct belongs_to and has_many declarations and ensure foreign key columns and indexes exist in the database.
**
```
rails generate model Order customer:references
rails generate model OrderItem order:references product:references quantity:integer


class Customer < ApplicationRecord
  has_many :orders, dependent: :destroy
  has_many :order_items, through: :orders
end

class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items
  has_many :products, through: :order_items
end

class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product
end

class Product < ApplicationRecord
  has_many :order_items
  has_many :orders, through: :order_items
end
```


**2.
Associate Product with Category (a product must have a category) and add a one-to-one relationship between Product and Inventory.
**
```
rails generate migration AddCategoryToProducts category:references
bin/rails g migration AddInventory_LogToProduct inventory_log:references

in product.rb (models)
has_many :category
has_one :inventory_log, dependent: :destroy

class InventoryLog < ApplicationRecord
  belongs_to :Product 
end


class Category < ApplicationRecord
    has_many :products
end


```

**3.
Configure orders so that deleting an order automatically removes its line items. Test what happens when you try to delete a customer who has existing orders.
**
```
class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
end

```

**4.
Set up a shortcut so you can call customer.products and get back all products that customer has ever ordered, without writing any SQL.
**
```
in product.rb
has_and_belongs_to_many :customers

in customer.rb
has_and_belongs_to_many :products
```

**5.
Use the association's build method to add a line item to an order without saving immediately. Explain in a comment what separates build from create in this context.
**
```
order = Order.find(1)
item = order.order_items.build(product_id: 5)
```

## active query.
**1.

Add a low_stock scope to Product (fewer than 5 units) and a by_category(id) scope. Verify they can be chained together.
**
```
scope :low_stock, -> {where("stock_count < 5")}
scope :by_category, ->(id) {where(category_id: id)}
```

**2.
Write a query that returns the 20 largest orders from the past 30 days, most expensive first.
**
```
Product.order(price: :asc).where("created_at > ?", 4.week.ago).limit(3)

```

**3.
Write a single query that returns each category along with its product count and average product price.
**
```
Category.joins(:product).group("Categories_name").count
```

**4.
Find the top 10 customers ranked by their total spend across all orders. The result should be Customer records, not raw ids or numbers.
**
```
Customer.joins(:orders)
```

**5.
Fetch 10 recent orders along with their line items and products in a single efficient query. Show the query log before and after to confirm the N+1 is gone.
**
```
orders.each do |order|
   puts OrderItem.all
   puts Customer.all
 end
```