class SplitSourceProperties < ActiveRecord::Migration[8.0]
  def change
    add_column :scent_notes, :botanical_source, :string
    add_column :scent_notes, :geographic_origin, :string
    add_column :scent_notes, :producer, :string
    remove_column :scent_notes, :origin, :string
    remove_column :scent_notes, :manufacturer, :string
  end
end
