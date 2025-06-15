class CreateSlotBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :slot_bookings do |t|
      t.references :booking_request, null: false, foreign_key: true
      t.datetime :booking_date
      t.string :slot_time

      t.timestamps
    end
  end
end
