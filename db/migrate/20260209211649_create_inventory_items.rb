class CreateInventoryItems < ActiveRecord::Migration[8.0]
  def change
    create_table :inventory_items do |t|
      t.references :user, null: false, foreign_key: true
      t.references :ingredient, null: false, foreign_key: true
      t.decimal :quantity, precision: 10, scale: 4, null: false
      t.integer :unit, null: false
      t.date :purchase_date
      t.date :expiry_date
      t.string :supplier
      t.string :batch_number
      t.decimal :cost, precision: 10, scale: 2
      t.string :cost_currency, default: "USD"
      t.text :notes

      t.timestamps
    end

    add_index :inventory_items, [ :user_id, :ingredient_id ]
  end
end
