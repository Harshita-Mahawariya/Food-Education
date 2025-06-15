class AddPriorityToSlotBooking < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :priority, :integer, default: 1
  end
end
