class AddClassToSlotBooking < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :klass, :string
    add_column :slot_bookings, :grade, :string
    remove_column :slot_bookings, :classes_count
  end
end
