class IfraIngredientsController < ApplicationController
  def index
    ifra_ingredients = IfraIngredient.order(:name)
    ifra_ingredients = ifra_ingredients.where("name LIKE ? OR cas_number LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%") if params[:search].present?
    @pagy, @ifra_ingredients = pagy(ifra_ingredients)
  end

  def show
    @ifra_ingredient = IfraIngredient.find_by!(slug: params[:id])
    @ifra_limits = @ifra_ingredient.ifra_limits.order(:category)
  end
end
