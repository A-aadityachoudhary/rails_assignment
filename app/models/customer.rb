class Customer < ApplicationRecord
    validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
    validate :phone_validation
    after_validation :log_errors
    has_many :orders, dependent: :destroy
    has_many :order_items, through: :orders
    # has_and_belongs_to_many :products
    
    def phone_validation
        errors.add("#{phone} this number is not valid, otp must required") unless sms_opt_in.present?
    end
    
    def log_errors
      if errors.any?
        Rails.logger.error("Validation failed: #{errors.full_messages.join(', ')}")
      end
    end
end
