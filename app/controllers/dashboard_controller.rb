class DashboardController < ApplicationController
  def index
    @formulas_count = current_user.formulas.count
    @inventory_count = current_user.inventory_items.count
    @recent_formulas = current_user.formulas.order(updated_at: :desc).limit(5)
  end
end
