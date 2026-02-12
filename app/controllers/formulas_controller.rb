class FormulasController < ApplicationController
  before_action :verify_workshop_access
  before_action :set_formula, only: [ :show, :edit, :update, :destroy, :duplicate, :compliance ]

  def index
    formulas = current_user.formulas.order(updated_at: :desc)
    formulas = formulas.where(status: params[:status]) if params[:status].present?
    formulas = formulas.where("name LIKE ? OR description LIKE ?", "%#{params[:search]}%", "%#{params[:search]}%") if params[:search].present?
    @pagy, @formulas = pagy(formulas)
  end

  def show
    @calculator = FormulaCalculator.new(@formula)
    @formula_ingredients = @formula.formula_ingredients.includes(:ingredient).order(:created_at)
  end

  def new
    @formula = current_user.formulas.build
  end

  def edit
  end

  def create
    @formula = current_user.formulas.build(formula_params)

    if @formula.save
      redirect_to @formula, notice: "Formula was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @formula.update(formula_params)
      redirect_to @formula, notice: "Formula was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @formula.destroy
    redirect_to formulas_path, notice: "Formula was successfully deleted.", status: :see_other
  end

  def duplicate
    new_formula = @formula.dup
    new_formula.version = @formula.version + 1
    new_formula.parent_id = @formula.id
    new_formula.status = :draft

    @formula.formula_ingredients.each do |fi|
      new_formula.formula_ingredients.build(
        ingredient_id: fi.ingredient_id,
        amount: fi.amount,
        unit: fi.unit,
        role: fi.role,
        notes: fi.notes
      )
    end

    if new_formula.save
      redirect_to new_formula, notice: "Version #{new_formula.version} created."
    else
      redirect_to @formula, alert: "Could not create new version."
    end
  end

  def compliance
    @calculator = FormulaCalculator.new(@formula)
    @formula_ingredients = @formula.formula_ingredients.includes(:ingredient)
  end

  private

  def set_formula
    @formula = current_user.formulas.find_by!(slug: params[:id])
  end

  def formula_params
    params.require(:formula).permit(:name, :description, :status, :total_volume_ml, :ifra_category)
  end
end
