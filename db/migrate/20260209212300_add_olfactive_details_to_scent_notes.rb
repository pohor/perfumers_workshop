class AddOlfactiveDetailsToScentNotes < ActiveRecord::Migration[8.0]
  def change
    add_column :scent_notes, :volatility, :integer
    add_column :scent_notes, :longevity, :integer
    add_column :scent_notes, :intensity, :integer
    add_column :scent_notes, :olfactive_profile, :text
    add_column :scent_notes, :characteristics, :string
    add_column :scent_notes, :synonyms, :string
    add_column :scent_notes, :origin, :string
    add_column :scent_notes, :extraction_method, :string
    add_column :scent_notes, :blending_tip, :text
  end
end
