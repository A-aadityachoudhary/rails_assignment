class Product < ApplicationRecord
    validates :price, numericality:{greater_than: 0 }
    validates :name, presence: true, length: {in: 2..100}
    validates :stock_count, numericality:{greater_than_or_equal_to: 0 }
    validate :name_validation

    def name_validation
        errors.add(:name, "is not valid") if name=="discontinued"
    end
end
 