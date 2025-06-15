class AddColumnsToSlotBookingAndTempSlotBooking < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :start_time, :datetime, null: false
    add_column :slot_bookings, :end_time, :datetime, null: false
    add_column :slot_bookings, :status, :boolean, default: false
    add_column :slot_bookings, :availability, :boolean, default: false
    add_column :slot_bookings, :number_of_users, :integer, default: 0
    add_column :slot_bookings, :panel, :string
    add_column :slot_bookings, :meridian_time, :string
    add_column :temp_slot_bookings, :start_time, :datetime, null: false
    add_column :temp_slot_bookings, :end_time, :datetime, null: false
    add_column :temp_slot_bookings, :status, :boolean, default: false
    add_column :temp_slot_bookings, :availability, :boolean, default: false
    add_column :temp_slot_bookings, :number_of_users, :integer, default: 0
    add_column :temp_slot_bookings, :panel, :string
    add_column :temp_slot_bookings, :meridian_time, :string
  end
end
