class CreateIfraIngredients < ActiveRecord::Migration[8.0]
  def change
    create_table :ifra_ingredients do |t|
      t.string :name, null: false
      t.string :cas_number
      t.string :amendment, null: false
      t.string :ifra_key
      t.text :notes

      t.timestamps
    end

    add_index :ifra_ingredients, :name
    add_index :ifra_ingredients, :cas_number
  end
end
