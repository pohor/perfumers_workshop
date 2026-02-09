class CreateScentNotePairings < ActiveRecord::Migration[8.0]
  def change
    create_table :scent_note_pairings do |t|
      t.references :scent_note, null: false, foreign_key: true
      t.bigint :paired_note_id, null: false
      t.integer :harmony_type, null: false, default: 0
      t.text :notes

      t.timestamps
    end

    add_foreign_key :scent_note_pairings, :scent_notes, column: :paired_note_id
    add_index :scent_note_pairings, [ :scent_note_id, :paired_note_id ], unique: true
    add_index :scent_note_pairings, :paired_note_id
  end
end
