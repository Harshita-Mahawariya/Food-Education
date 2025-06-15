class AddLatitudeLongitudeToStoreInformation < ActiveRecord::Migration[8.0]
  def change
    add_column :store_informations, :latitude, :string
    add_column :store_informations, :longitude, :string
  end
end
