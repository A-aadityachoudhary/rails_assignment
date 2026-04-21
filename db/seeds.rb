# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


puts "Create Products"

for i in 7..14
  Product.create(name:"p#{i}",price:50,stock_count:10, active:true)
end

puts "Create Category"
for i in 4..7
  Category.create(name:"p#{i}",description:"here are some categories")
end