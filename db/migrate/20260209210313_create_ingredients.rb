class CreateIngredients < ActiveRecord::Migration[8.0]
  def change
    create_table :ingredients do |t|
      t.string :name, null: false
      t.text :description
      t.string :cas_number
      t.string :supplier
      t.integer :ingredient_type, null: false, default: 0
      t.decimal :dilution_percent, precision: 5, scale: 2, default: 100.0
      t.decimal :specific_gravity, precision: 6, scale: 4, default: 1.0
      t.decimal :cost_per_unit, precision: 10, scale: 2
      t.string :cost_unit, default: "ml"

      t.timestamps
    end

    add_index :ingredients, :name
    add_index :ingredients, :cas_number
    add_index :ingredients, :ingredient_type
  end
end
