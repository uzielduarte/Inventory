class Order < ApplicationRecord
  belongs_to :customer
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items

  def total
    order_items.sum { |item| item.quantity * item.unit_price }
  end
end
