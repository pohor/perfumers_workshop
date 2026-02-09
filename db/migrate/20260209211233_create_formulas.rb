class CreateFormulas < ActiveRecord::Migration[8.0]
  def change
    create_table :formulas do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.integer :status, null: false, default: 0
      t.decimal :total_volume_ml, precision: 10, scale: 2
      t.integer :version, null: false, default: 1
      t.bigint :parent_id
      t.integer :ifra_category

      t.timestamps
    end

    add_index :formulas, [ :user_id, :name ]
    add_foreign_key :formulas, :formulas, column: :parent_id
  end
end
