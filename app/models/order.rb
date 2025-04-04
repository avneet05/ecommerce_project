class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items
  has_many :products, through: :order_items
  has_one :payment

  enum status: { pending: 'Pending', shipped: 'Shipped', delivered: 'Delivered' }
end

