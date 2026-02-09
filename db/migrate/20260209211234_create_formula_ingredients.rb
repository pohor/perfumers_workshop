class CreateFormulaIngredients < ActiveRecord::Migration[8.0]
  def change
    create_table :formula_ingredients do |t|
      t.references :formula, null: false, foreign_key: true
      t.references :ingredient, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 4, null: false
      t.integer :unit, null: false
      t.integer :role
      t.text :notes

      t.timestamps
    end

    add_index :formula_ingredients, [ :formula_id, :ingredient_id ], unique: true
  end
end
