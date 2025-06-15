class AddPersonInChargeAndSchoolInfoDisplayToMClasses < ActiveRecord::Migration[8.0]
  def change
    add_column :m_classes, :person_in_charge, :string
    add_column :m_classes, :school_info_display, :string
  end
end
