class FormulaIngredient < ApplicationRecord
  belongs_to :formula
  belongs_to :ingredient

  enum :unit, { ml: 0, drops: 1, grams: 2, percent: 3 }
  enum :role, { top_note: 0, middle_note: 1, base_note: 2, fixative: 3, solvent: 4 }

  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :unit, presence: true
  validates :ingredient_id, uniqueness: { scope: :formula_id }

  DROPS_PER_ML = 20.0
  DEFAULT_SPECIFIC_GRAVITY = 1.0

  def amount_in_ml
    case unit
    when "ml"      then amount
    when "drops"   then amount / DROPS_PER_ML
    when "grams"   then amount / specific_gravity_value
    when "percent" then formula.total_volume_ml ? (amount / 100.0) * formula.total_volume_ml : nil
    end
  end

  def amount_in_grams
    ml = amount_in_ml
    ml ? ml * specific_gravity_value : nil
  end

  def amount_in_drops
    ml = amount_in_ml
    ml ? ml * DROPS_PER_ML : nil
  end

  def percentage
    return amount if unit == "percent"
    return nil unless formula.total_volume_ml&.positive?
    ml = amount_in_ml
    ml ? (ml / formula.total_volume_ml * 100.0) : nil
  end

  private

  def specific_gravity_value
    ingredient&.specific_gravity || DEFAULT_SPECIFIC_GRAVITY
  end
end
