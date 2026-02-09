class FormulaCalculator
  attr_reader :formula

  def initialize(formula)
    @formula = formula
  end

  def total_ml
    formula.formula_ingredients.includes(:ingredient).sum do |fi|
      fi.amount_in_ml || 0
    end
  end

  def total_grams
    formula.formula_ingredients.includes(:ingredient).sum do |fi|
      fi.amount_in_grams || 0
    end
  end

  def total_drops
    formula.formula_ingredients.includes(:ingredient).sum do |fi|
      fi.amount_in_drops || 0
    end
  end

  def ingredient_percentages
    total = total_ml
    return {} if total.zero?

    formula.formula_ingredients.includes(:ingredient).each_with_object({}) do |fi, hash|
      ml = fi.amount_in_ml || 0
      hash[fi.id] = {
        ingredient: fi.ingredient,
        ml: ml.round(4),
        grams: (fi.amount_in_grams || 0).round(4),
        drops: (fi.amount_in_drops || 0).round(1),
        percentage: (ml / total * 100.0).round(4)
      }
    end
  end
end
