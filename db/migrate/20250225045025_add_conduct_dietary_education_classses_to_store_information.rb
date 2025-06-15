class AddConductDietaryEducationClasssesToStoreInformation < ActiveRecord::Migration[8.0]
  def change
    add_column :store_informations, :conduct_dietary_education_classes, :boolean, default: false
  end
end
