class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
    validates :name, null: false, length: {in 2..100}
    validates :stock_count, numericality:{greater_than_or_equal_to: 0 }
end
