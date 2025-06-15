class AddClassesCountToSlotBooking < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :classes_count, :integer, default: 0
    add_column :slot_bookings, :students_count, :integer, default: 0
  end
end
