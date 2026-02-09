class FormulaIngredientsController < ApplicationController
  before_action :set_formula

  def create
    @formula_ingredient = @formula.formula_ingredients.build(formula_ingredient_params)

    if @formula_ingredient.save
      redirect_to @formula, notice: "Ingredient added to formula."
    else
      redirect_to @formula, alert: @formula_ingredient.errors.full_messages.join(", ")
    end
  end

  def update
    @formula_ingredient = @formula.formula_ingredients.find(params[:id])

    if @formula_ingredient.update(formula_ingredient_params)
      redirect_to @formula, notice: "Ingredient updated."
    else
      redirect_to @formula, alert: @formula_ingredient.errors.full_messages.join(", ")
    end
  end

  def destroy
    @formula_ingredient = @formula.formula_ingredients.find(params[:id])
    @formula_ingredient.destroy
    redirect_to @formula, notice: "Ingredient removed from formula.", status: :see_other
  end

  private

  def set_formula
    @formula = current_user.formulas.find(params[:formula_id])
  end

  def formula_ingredient_params
    params.require(:formula_ingredient).permit(:ingredient_id, :amount, :unit, :role, :notes)
  end
end
