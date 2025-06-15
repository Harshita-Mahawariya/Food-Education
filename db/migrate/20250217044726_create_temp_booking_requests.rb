class CreateTempBookingRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :temp_booking_requests do |t|
      t.string :booking_id
      t.string :visitor_id

      t.timestamps
    end
  end
end
