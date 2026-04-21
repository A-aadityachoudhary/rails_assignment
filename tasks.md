<!-- console information
ails-assignment(dev):016> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='RailsAssignment'*/
=> 
[#<Product:0x000071bf2575ce60 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">,
 #<Product:0x000071bf2575cd20 id: 2, name: "eraser", price: 0.5e1, stock_count: 10, active: false, created_at: "2026-04-21 06:47:12.754856000 +0000", updated_at: "2026-04-21 06:47:12.754856000 +0000">,
 #<Product:0x000071bf2575cbe0 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">,
 #<Product:0x000071bf2575c960 id: 4, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:50:53.925653000 +0000", updated_at: "2026-04-21 06:50:53.925653000 +0000">]
rails-assignment(dev):017> p4 = Product.find(4)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 4 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x000071bf2576d210 id: 4, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:50:53.925653000 +0000", updated_at: "2026-04-21 06:50:53.925653000 +0000">
rails-assignment(dev):018> p4.destroy
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Destroy (1.3ms)  DELETE FROM "products" WHERE "products"."id" = 4 /*application='RailsAssignment'*/
  TRANSACTION (0.2ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> #<Product:0x000071bf2576d210 id: 4, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:50:53.925653000 +0000", updated_at: "2026-04-21 06:50:53.925653000 +0000">
rails-assignment(dev):019> Product.all
  Product Load (0.4ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='RailsAssignment'*/
=> 
[#<Product:0x000071bf25756060 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">,
 #<Product:0x000071bf25755f20 id: 2, name: "eraser", price: 0.5e1, stock_count: 10, active: false, created_at: "2026-04-21 06:47:12.754856000 +0000", updated_at: "2026-04-21 06:47:12.754856000 +0000">,
 #<Product:0x000071bf25755de0 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">]
rails-assignment(dev):020> 
rails-assignment(dev):021> EXIT
(rails-assignment):21:in `<main>': uninitialized constant EXIT (NameError)

EXIT
^^^^
rails-assignment(dev):022> exit
aaditya@aaditya-IdeaPad-3-15IIL05:~/Desktop/rails_assignment$ git status
On branch active_record_basics
nothing to commit, working tree clean
aaditya@aaditya-IdeaPad-3-15IIL05:~/Desktop/rails_assignment$ rails c
Loading development environment (Rails 8.1.3)
rails-assignment(dev):001> 
rails-assignment(dev):002> 
rails-assignment(dev):003> p3 = Product.create!(name: "Keyboard", price: 100)
rails-assignment(dev):004> 
rails-assignment(dev):005* begin
rails-assignment(dev):006*   Product.create!(price: 100)
rails-assignment(dev):007* rescue ActiveRecord::RecordInvalid => e
rails-assignment(dev):008*   puts e.message
rails-assignment(dev):009> end
rails-assignment(dev):010> 
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Create (0.6ms)  INSERT INTO "products" ("name", "price", "stock_count", "active", "created_at", "updated_at") VALUES ('Keyboard', 100.0, NULL, NULL, '2026-04-21 06:55:36.964293', '2026-04-21 06:55:36.964293') RETURNING "id" /*application='RailsAssignment'*/
  TRANSACTION (2.0ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Create (0.5ms)  INSERT INTO "products" ("name", "price", "stock_count", "active", "created_at", "updated_at") VALUES (NULL, 100.0, NULL, NULL, '2026-04-21 06:55:36.969312', '2026-04-21 06:55:36.969312') RETURNING "id" /*application='RailsAssignment'*/
  TRANSACTION (0.2ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> #<Product:0x00007f569d401910 id: 6, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.969312000 +0000", updated_at: "2026-04-21 06:55:36.969312000 +0000">
rails-assignment(dev):011> p4 = Product.find(5)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 5 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x00007f569c55b910 id: 5, name: "Keyboard", price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.964293000 +0000", updated_at: "2026-04-21 06:55:36.964293000 +0000">
rails-assignment(dev):012> p4.destroy
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Destroy (0.7ms)  DELETE FROM "products" WHERE "products"."id" = 5 /*application='RailsAssignment'*/
  TRANSACTION (0.1ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> #<Product:0x00007f569c55b910 id: 5, name: "Keyboard", price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.964293000 +0000", updated_at: "2026-04-21 06:55:36.964293000 +0000">
rails-assignment(dev):013> Product.all
  Product Load (0.4ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='RailsAssignment'*/
=> 
[#<Product:0x00007f569b72d208 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">,
 #<Product:0x00007f569b72d0c8 id: 2, name: "eraser", price: 0.5e1, stock_count: 10, active: false, created_at: "2026-04-21 06:47:12.754856000 +0000", updated_at: "2026-04-21 06:47:12.754856000 +0000">,
 #<Product:0x00007f569b72cf88 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">,
 #<Product:0x00007f569b72ce48 id: 6, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.969312000 +0000", updated_at: "2026-04-21 06:55:36.969312000 +0000">]
rails-assignment(dev):014> p4 = Product.find(6)
  Product Load (0.3ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 6 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x00007f569b72b688 id: 6, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.969312000 +0000", updated_at: "2026-04-21 06:55:36.969312000 +0000">
rails-assignment(dev):015> p4.destroy
  TRANSACTION (0.2ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Destroy (0.8ms)  DELETE FROM "products" WHERE "products"."id" = 6 /*application='RailsAssignment'*/
  TRANSACTION (0.3ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> #<Product:0x00007f569b72b688 id: 6, name: nil, price: 0.1e3, stock_count: nil, active: nil, created_at: "2026-04-21 06:55:36.969312000 +0000", updated_at: "2026-04-21 06:55:36.969312000 +0000">
rails-assignment(dev):016> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='RailsAssignment'*/
=> 
[#<Product:0x00007f569b724d88 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">,
 #<Product:0x00007f569b724c48 id: 2, name: "eraser", price: 0.5e1, stock_count: 10, active: false, created_at: "2026-04-21 06:47:12.754856000 +0000", updated_at: "2026-04-21 06:47:12.754856000 +0000">,
 #<Product:0x00007f569b724b08 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">]
rails-assignment(dev):017> clear
(rails-assignment):17:in `<main>': undefined local variable or method `clear' for main (NameError)

clear
^^^^^
Did you mean?  caller
rails-assignment(dev):018> exit
aaditya@aaditya-IdeaPad-3-15IIL05:~/Desktop/rails_assignment$ Product.find(1)
bash: syntax error near unexpected token `1'
aaditya@aaditya-IdeaPad-3-15IIL05:~/Desktop/rails_assignment$ p1 = Product.find(1)
bash: syntax error near unexpected token `('
aaditya@aaditya-IdeaPad-3-15IIL05:~/Desktop/rails_assignment$ rails c
Loading development environment (Rails 8.1.3)
rails-assignment(dev):001> Product.find(1)
  Product Load (0.2ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 1 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x0000708dd98f8810 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">
rails-assignment(dev):002> Product.find(name:"pen")
  Product Load (0.3ms)  SELECT "products".* FROM "products" WHERE "products"."id" = NULL LIMIT 1 /*application='RailsAssignment'*/
(rails-assignment):2:in `<main>': Couldn't find Product with 'id'={:name=>"pen"} (ActiveRecord::RecordNotFound)
rails-assignment(dev):003> Product.find_by(name:"pen")
  Product Load (0.3ms)  SELECT "products".* FROM "products" WHERE "products"."name" = 'pen' LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x0000708dda56bf48 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">
rails-assignment(dev):004> p1= Product.find(1)
  Product Load (0.3ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 1 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x0000708dda56b688 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 06:41:30.584447000 +0000">
rails-assignment(dev):005> p1.update_attribute(price:25)
(rails-assignment):5:in `<main>': wrong number of arguments (given 1, expected 2) (ArgumentError)
rails-assignment(dev):006> p1.updatee(price:25)
(rails-assignment):6:in `<main>': undefined method `updatee' for an instance of Product (NoMethodError)
Did you mean?  update
               update!
rails-assignment(dev):007> p1.update(price:25)
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Update (0.7ms)  UPDATE "products" SET "price" = 25.0, "updated_at" = '2026-04-21 07:03:43.199107' WHERE "products"."id" = 1 /*application='RailsAssignment'*/
  TRANSACTION (2.0ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> true
rails-assignment(dev):008> p1.show
(rails-assignment):8:in `<main>': undefined method `show' for an instance of Product (NoMethodError)
rails-assignment(dev):009> p1
=> #<Product:0x0000708dda56b688 id: 1, name: "pen", price: 0.25e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 07:03:43.199107000 +0000">
rails-assignment(dev):010> p1.price(20)
(rails-assignment):10:in `<main>': wrong number of arguments (given 1, expected 0) (ArgumentError)
rails-assignment(dev):011> p1
=> #<Product:0x0000708dda56b688 id: 1, name: "pen", price: 0.25e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 07:03:43.199107000 +0000">
rails-assignment(dev):012> p1.price = 20
=> 20
rails-assignment(dev):013> p1.save
  TRANSACTION (0.2ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Update (0.7ms)  UPDATE "products" SET "price" = 20.0, "updated_at" = '2026-04-21 07:06:57.421859' WHERE "products"."id" = 1 /*application='RailsAssignment'*/
  TRANSACTION (0.3ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> true
rails-assignment(dev):014> p1 = Product.find(3)
  Product Load (0.3ms)  SELECT "products".* FROM "products" WHERE "products"."id" = 3 LIMIT 1 /*application='RailsAssignment'*/
=> #<Product:0x0000708dd953ce60 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">
rails-assignment(dev):015> p1.destroy
  TRANSACTION (0.1ms)  BEGIN immediate TRANSACTION /*application='RailsAssignment'*/
  Product Destroy (0.8ms)  DELETE FROM "products" WHERE "products"."id" = 3 /*application='RailsAssignment'*/
  TRANSACTION (0.4ms)  COMMIT TRANSACTION /*application='RailsAssignment'*/
=> #<Product:0x0000708dd953ce60 id: 3, name: "sharper", price: 0.5e1, stock_count: 15, active: true, created_at: "2026-04-21 06:50:17.638244000 +0000", updated_at: "2026-04-21 06:50:17.638244000 +0000">
rails-assignment(dev):016> Product.all
  Product Load (0.3ms)  SELECT "products".* FROM "products" /* loading for pp */ LIMIT 11 /*application='RailsAssignment'*/
=> 
[#<Product:0x0000708dd953dc20 id: 1, name: "pen", price: 0.2e2, stock_count: 12, active: true, created_at: "2026-04-21 06:41:30.584447000 +0000", updated_at: "2026-04-21 07:06:57.421859000 +0000">,
 #<Product:0x0000708dd953dae0 id: 2, name: "eraser", price: 0.5e1, stock_count: 10, active: false, created_at: "2026-04-21 06:47:12.754856000 +0000", updated_at: "2026-04-21 06:47:12.754856000 +0000">]
rails-assignment(dev):017> Product.column_names
=> ["id", "name", "price", "stock_count", "active", "created_at", "updated_at"] -->
