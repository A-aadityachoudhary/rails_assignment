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
