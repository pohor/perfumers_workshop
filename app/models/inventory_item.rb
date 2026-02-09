class InventoryItem < ApplicationRecord
  belongs_to :user
  belongs_to :ingredient

  enum :unit, { ml: 0, grams: 1, oz: 2 }

  validates :quantity, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :unit, presence: true
  validates :cost, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  scope :in_stock, -> { where("quantity > 0") }
  scope :expired, -> { where("expiry_date < ?", Date.current) }
  scope :expiring_soon, -> { where("expiry_date BETWEEN ? AND ?", Date.current, 30.days.from_now) }
end
