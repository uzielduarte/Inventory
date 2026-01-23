class OrderItem < ApplicationRecord
  belongs_to :order
  belongs_to :product

  validates :quantity, presence: true, numericality: { only_integer: true, greater_than: 0 }
  validates :unit_price, presence: true, numericality: { greater_than: 0 }

  validate :stuck_must_be_available, on: :create
  after_create :reduce_product_stock

  private

  def stuck_must_be_available
    if product.nil? || product.stock < quantity
      errors.add(:quantity, "No hay suficiente stock disponible: #{product&.stock}")
    end
  end

  def reduce_product_stock
    product.update_columns(stock: product.stock - quantity)
  end
end
