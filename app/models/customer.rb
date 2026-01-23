class Customer < ApplicationRecord
  has_many :orders
  has_many :order_items, through: :orders
  has_many :products, through: :order_items

  validates :first_name, presence: true
  validates :last_name_paternal, presence: true
  validates :birth_date, presence: true
  validate :ser_mayor_de_edad

  def ser_mayor_de_edad
    return if birth_date.blank?

    edad = ((Date.today - birth_date) / 365.25).to_i

    if edad < 18
      errors.add(:birth_date, "Cliente debe ser mayor de edad para ser registrado.")
    end
  end
end
