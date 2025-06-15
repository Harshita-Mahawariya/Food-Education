class CreateTempSlotBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :temp_slot_bookings do |t|
      t.references :temp_booking_request, null: false, foreign_key: true
      t.date :booking_date
      t.string :slot_time
      t.integer :priority, default: 0

      t.timestamps
    end
  end
end
