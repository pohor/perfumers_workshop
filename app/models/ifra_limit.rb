class IfraLimit < ApplicationRecord
  belongs_to :ifra_ingredient

  enum :restriction_type, {
    prohibition: 0,
    restriction: 1,
    specification: 2,
    no_restriction: 3
  }

  validates :category, presence: true, inclusion: { in: 1..11 },
            uniqueness: { scope: :ifra_ingredient_id }
  validates :restriction_type, presence: true
  validates :max_percentage, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def category_name
    IfraIngredient.category_name(category)
  end
end
