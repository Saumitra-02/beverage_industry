class OrderItem < ApplicationRecord
  belongs_to :Order, :Product
end
