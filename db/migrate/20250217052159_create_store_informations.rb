class CreateStoreInformations < ActiveRecord::Migration[8.0]
  def change
    create_table :store_informations do |t|
      t.integer :code
      t.string :name
      t.string :city_code
      t.integer :prefecture_code
      t.string :prefecture_name
      t.string :full_address
      t.string :city_name

      t.timestamps
    end
  end
end
