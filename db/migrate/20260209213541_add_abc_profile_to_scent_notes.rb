class AddAbcProfileToScentNotes < ActiveRecord::Migration[8.0]
  def change
    add_column :scent_notes, :abc_profile, :json
  end
end
