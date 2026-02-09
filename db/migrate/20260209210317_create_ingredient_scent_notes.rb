class CreateIngredientScentNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :ingredient_scent_notes do |t|
      t.references :ingredient, null: false, foreign_key: true
      t.references :scent_note, null: false, foreign_key: true

      t.timestamps
    end

    add_index :ingredient_scent_notes, [ :ingredient_id, :scent_note_id ], unique: true
  end
end
