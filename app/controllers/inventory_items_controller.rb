class InventoryItemsController < ApplicationController
  before_action :set_inventory_item, only: [ :show, :edit, :update, :destroy ]

  def index
    @inventory_items = current_user.inventory_items.includes(:ingredient).order("ingredients.name")
    @inventory_items = @inventory_items.where("ingredients.name LIKE ?", "%#{params[:search]}%").references(:ingredient) if params[:search].present?

    case params[:filter]
    when "low_stock"
      @inventory_items = @inventory_items.where("inventory_items.quantity > 0 AND inventory_items.quantity < 10")
    when "expired"
      @inventory_items = @inventory_items.expired
    when "expiring_soon"
      @inventory_items = @inventory_items.expiring_soon
    when "out_of_stock"
      @inventory_items = @inventory_items.where(quantity: 0)
    end
  end

  def show
  end

  def new
    @inventory_item = current_user.inventory_items.build
  end

  def edit
  end

  def create
    @inventory_item = current_user.inventory_items.build(inventory_item_params)

    if @inventory_item.save
      redirect_to inventory_items_path, notice: "Inventory item was successfully added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @inventory_item.update(inventory_item_params)
      redirect_to inventory_items_path, notice: "Inventory item was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @inventory_item.destroy
    redirect_to inventory_items_path, notice: "Inventory item was successfully deleted.", status: :see_other
  end

  private

  def set_inventory_item
    @inventory_item = current_user.inventory_items.find(params[:id])
  end

  def inventory_item_params
    params.require(:inventory_item).permit(:ingredient_id, :quantity, :unit,
      :purchase_date, :expiry_date, :supplier, :batch_number,
      :cost, :cost_currency, :notes)
  end
end
