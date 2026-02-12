class Formula < ApplicationRecord
  include Sluggable
  belongs_to :user
  belongs_to :parent, class_name: "Formula", optional: true
  has_many :versions, class_name: "Formula", foreign_key: :parent_id
  has_many :formula_ingredients, dependent: :destroy
  has_many :ingredients, through: :formula_ingredients

  enum :status, { draft: 0, active: 1, archived: 2 }

  validates :name, presence: true
  validates :version, presence: true, numericality: { greater_than: 0 }
  validates :total_volume_ml, numericality: { greater_than: 0 }, allow_nil: true
  validates :ifra_category, inclusion: { in: 1..11 }, allow_nil: true

  accepts_nested_attributes_for :formula_ingredients,
                                allow_destroy: true,
                                reject_if: :all_blank
end
