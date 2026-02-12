class Ingredient < ApplicationRecord
  include Sluggable
  enum :ingredient_type, {
    essential_oil: 0, absolute: 1, concrete: 2,
    synthetic: 3, isolate: 4, tincture: 5,
    co2_extract: 6, carrier: 7, solvent: 8, other: 9
  }

  has_many :ingredient_scent_notes, dependent: :destroy
  has_many :scent_notes, through: :ingredient_scent_notes
  has_many :formula_ingredients, dependent: :restrict_with_error
  has_many :formulas, through: :formula_ingredients
  has_many :inventory_items, dependent: :restrict_with_error

  validates :name, presence: true
  validates :ingredient_type, presence: true
  validates :dilution_percent, numericality: { greater_than: 0, less_than_or_equal_to: 100 }
  validates :specific_gravity, numericality: { greater_than: 0 }
end
