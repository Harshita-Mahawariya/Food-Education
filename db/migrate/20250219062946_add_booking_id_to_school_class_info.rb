class AddBookingIdToSchoolClassInfo < ActiveRecord::Migration[8.0]
  def change
    add_column :school_class_infos, :booking_id, :string
    add_column :temp_school_class_infos, :booking_id, :string
  end
end
