class Product < ApplicationRecord
    validates :name, presence: true, length: { minimum: 5, maximum: 50 }
    validates :description, presence: true, length: { minimum: 20, maximum: 500 }
    validates :price, presence: true, numericality: {greater_than: 0} # ensuring the price is always greater than 0
    validate :availability_must_be_true, on: :create

    #setting the default value for availability
    after_initialize :set_default_available, if: :new_record? #after_initialize hook sets the available to true if a new product is created

    private

    def availability_must_be_true
        errors.add(:available, "must be true when creating a new item") unless available == true
    end

    def set_default_available
        self.available = true if self.available.nil?
    end

end
