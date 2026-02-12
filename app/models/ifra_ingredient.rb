class IfraIngredient < ApplicationRecord
  include Sluggable
  has_many :ifra_limits, dependent: :destroy
  has_many :scent_notes

  validates :name, presence: true
  validates :amendment, presence: true

  CATEGORIES = {
    1 => "Lip products, toys",
    2 => "Deodorants / antiperspirants",
    3 => "Hydroalcoholic products (shaved skin)",
    4 => "Fine fragrance",
    5 => "Body lotions, oils (large body areas)",
    6 => "Mouthwash, toothpaste",
    7 => "Intimate wipes, baby wipes",
    8 => "Hair styling (leave-on)",
    9 => "Hair products (rinse-off)",
    10 => "Household cleaning products",
    11 => "Candles, room sprays, diffusers"
  }.freeze

  def self.category_name(number)
    CATEGORIES[number] || "Category #{number}"
  end
end
