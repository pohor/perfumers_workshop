class IngredientScentNote < ApplicationRecord
  belongs_to :ingredient
  belongs_to :scent_note

  validates :scent_note_id, uniqueness: { scope: :ingredient_id }
end
