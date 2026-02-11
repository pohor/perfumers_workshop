class AddWorkshopAccessToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :workshop_access, :boolean
  end
end
