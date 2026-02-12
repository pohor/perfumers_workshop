class AddSlugToResources < ActiveRecord::Migration[8.0]
  def change
    add_column :scent_notes, :slug, :string
    add_column :ingredients, :slug, :string
    add_column :formulas, :slug, :string
    add_column :ifra_ingredients, :slug, :string

    add_index :scent_notes, :slug, unique: true
    add_index :ingredients, :slug, unique: true
    add_index :formulas, :slug, unique: true
    add_index :ifra_ingredients, :slug, unique: true
  end
end
