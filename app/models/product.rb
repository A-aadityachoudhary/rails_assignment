class Product < ApplicationRecord
    before_validation :set_sku, on: :create
    after_update :inventory_track 
    before_save :price_history 
    validates :price, numericality:{greater_than: 0 }
    validates :name, presence: true, length: {in: 2..100}
    validates :stock_count, numericality:{greater_than_or_equal_to: 0 }
    validate :name_validation
    before_destroy :check_stock
    after_commit { Rails.logger.info("timming difference help in figuring out which product is created at when.Easy to search.") }
    has_many :orders, through: :order_items
    has_many :order_items
    # has_and_belongs_to_many :customers
    belongs_to :category
    has_one :inventory_log, dependent: :destroy
    scope :low_stock, -> {where("stock_count < 5")}
    scope :by_category, ->(id) {where(category_id: id)}
    
    

    def name_validation
        errors.add(:name, "is not valid") if name=="discontinued"
    end
    private
    def set_sku
        return if sku.present?
        self.sku = "PROD-#{SecureRandom.hex(4)}"
    end

    def price_history
        if price_changed?
            puts "old value - #{price_was}, new value - #{price}"
        end
    end

    def inventory_track
        if previous_changes.key?("stock_count")
            puts "old value - #{stock_count_previously_was}, new value - #{stock_count}, difference = #{stock_count_previously_was - stock_count}"
        end
    end

    def check_stock
        if stock_count>0
            raise "product can't be deleted cause it is in stock."
        end
    end

end
 



