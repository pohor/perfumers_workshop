class IngredientsController < ApplicationController
  before_action :verify_workshop_access
  before_action :set_ingredient, only: [ :show, :edit, :update, :destroy ]

  def index
    ingredients = Ingredient.order(:name)
    ingredients = ingredients.where(ingredient_type: params[:ingredient_type]) if params[:ingredient_type].present?
    ingredients = ingredients.where("name LIKE ? OR cas_number LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%") if params[:search].present?
    @pagy, @ingredients = pagy(ingredients)
  end

  def show
  end

  def new
    @ingredient = Ingredient.new
  end

  def edit
  end

  def create
    @ingredient = Ingredient.new(ingredient_params)

    if @ingredient.save
      redirect_to @ingredient, notice: "Ingredient was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @ingredient.update(ingredient_params)
      redirect_to @ingredient, notice: "Ingredient was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @ingredient.destroy
      redirect_to ingredients_path, notice: "Ingredient was successfully deleted.", status: :see_other
    else
      redirect_to @ingredient, alert: "Cannot delete ingredient that is used in formulas or inventory.", status: :see_other
    end
  end

  private

  def set_ingredient
    @ingredient = Ingredient.find_by!(slug: params[:id])
  end

  def ingredient_params
    params.require(:ingredient).permit(:name, :description, :cas_number, :supplier,
      :ingredient_type, :dilution_percent, :specific_gravity,
      :cost_per_unit, :cost_unit, scent_note_ids: [])
  end
end
