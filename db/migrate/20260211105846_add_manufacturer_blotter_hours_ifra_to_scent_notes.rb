class AddManufacturerBlotterHoursIfraToScentNotes < ActiveRecord::Migration[8.0]
  def change
    add_column :scent_notes, :manufacturer, :string
    add_column :scent_notes, :blotter_hours, :decimal
    add_reference :scent_notes, :ifra_ingredient, null: true, foreign_key: true
  end
end
