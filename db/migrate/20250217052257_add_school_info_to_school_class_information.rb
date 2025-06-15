class AddSchoolInfoToSchoolClassInformation < ActiveRecord::Migration[8.0]
  def change
    add_reference :school_class_infos, :school_informations, null: false, foreign_key: true
  end
end
