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
 