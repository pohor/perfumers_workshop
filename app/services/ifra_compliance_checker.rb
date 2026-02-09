class IfraComplianceChecker
  Result = Struct.new(:compliant, :violations, :warnings, :unchecked, keyword_init: true)
  Violation = Struct.new(:formula_ingredient, :ingredient, :ifra_limit, :actual_percentage,
                         :max_percentage, :restriction_type, keyword_init: true)

  def initialize(formula)
    @formula = formula
    @calculator = FormulaCalculator.new(formula)
  end

  def check(category: nil)
    cat = category || @formula.ifra_category
    return Result.new(compliant: nil, violations: [], warnings: [], unchecked: all_ingredients) unless cat

    percentages = @calculator.ingredient_percentages
    violations = []
    warnings = []
    unchecked = []

    @formula.formula_ingredients.includes(ingredient: []).each do |fi|
      ifra_ing = IfraIngredient.find_by(cas_number: fi.ingredient.cas_number) if fi.ingredient.cas_number.present?

      unless ifra_ing
        unchecked << fi
        next
      end

      limit = ifra_ing.ifra_limits.find_by(category: cat)
      unless limit
        unchecked << fi
        next
      end

      actual_pct = percentages[fi.id]&.dig(:percentage) || 0

      case limit.restriction_type
      when "prohibition"
        violations << Violation.new(
          formula_ingredient: fi, ingredient: fi.ingredient,
          ifra_limit: limit, actual_percentage: actual_pct,
          max_percentage: 0, restriction_type: "prohibited"
        )
      when "restriction"
        if limit.max_percentage && actual_pct > limit.max_percentage.to_f
          violations << Violation.new(
            formula_ingredient: fi, ingredient: fi.ingredient,
            ifra_limit: limit, actual_percentage: actual_pct,
            max_percentage: limit.max_percentage, restriction_type: "exceeded"
          )
        end
      when "specification"
        warnings << Violation.new(
          formula_ingredient: fi, ingredient: fi.ingredient,
          ifra_limit: limit, actual_percentage: actual_pct,
          max_percentage: limit.max_percentage, restriction_type: "specification_required"
        )
      end
    end

    Result.new(
      compliant: violations.empty?,
      violations: violations,
      warnings: warnings,
      unchecked: unchecked
    )
  end

  private

  def all_ingredients
    @formula.formula_ingredients.to_a
  end
end
