class CreateIfraLimits < ActiveRecord::Migration[8.0]
  def change
    create_table :ifra_limits do |t|
      t.references :ifra_ingredient, null: false, foreign_key: true
      t.integer :category, null: false
      t.decimal :max_percentage, precision: 8, scale: 4
      t.integer :restriction_type, null: false, default: 1
      t.text :notes

      t.timestamps
    end

    add_index :ifra_limits, [ :ifra_ingredient_id, :category ], unique: true
  end
end
