class AddStatusToSlotBookings < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :slot_booking_status, :integer, default: 1, null: false
  end
end
