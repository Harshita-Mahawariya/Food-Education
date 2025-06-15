class CreateSchoolInformations < ActiveRecord::Migration[8.0]
  def change
    create_table :school_informations do |t|
      t.string :school_name
      t.string :school_name_furigana
      t.string :post_code
      t.text :address
      t.string :telephone_number
      t.string :person_in_charge
      t.string :person_in_charge_furigana

      t.timestamps
    end
  end
end
