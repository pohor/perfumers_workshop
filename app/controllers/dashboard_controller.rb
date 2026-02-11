class DashboardController < ApplicationController
  def index
    @formulas_count = current_user.formulas.count
    @inventory_count = current_user.inventory_items.count
    @scent_notes_count = ScentNote.count
    @ingredients_count = Ingredient.count

    # Formula breakdown
    @draft_count = current_user.formulas.draft.count
    @active_count = current_user.formulas.active.count
    @archived_count = current_user.formulas.archived.count

    # Inventory alerts
    @expired_items = current_user.inventory_items.expired.includes(:ingredient).limit(5)
    @expiring_items = current_user.inventory_items.expiring_soon.includes(:ingredient).limit(5)
    @low_stock_items = current_user.inventory_items.where("quantity > 0 AND quantity < 10").includes(:ingredient).limit(5)

    # Totals
    @total_inventory_value = current_user.inventory_items.where.not(cost: nil).sum(:cost)

    @recent_formulas = current_user.formulas.order(updated_at: :desc).limit(5)

    # Sample scent notes grouped by family for dashboard preview
    @sample_notes_by_family = ApplicationHelper::SCENT_CIRCLE_ORDER.first(6).each_with_object({}) do |family, hash|
      hash[family] = ScentNote.where(scent_family: family).order("RAND()").limit(3)
    end.select { |_, notes| notes.any? }
  end
end
