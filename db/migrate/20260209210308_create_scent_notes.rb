class CreateScentNotes < ActiveRecord::Migration[8.0]
  def change
    create_table :scent_notes do |t|
      t.string :name, null: false
      t.integer :scent_family, null: false
      t.integer :note_type, null: false
      t.text :description
      t.string :cas_number

      t.timestamps
    end

    add_index :scent_notes, :name, unique: true
    add_index :scent_notes, :scent_family
    add_index :scent_notes, :note_type
  end
end
