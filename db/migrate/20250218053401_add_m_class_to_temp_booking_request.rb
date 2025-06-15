class AddMClassToTempBookingRequest < ActiveRecord::Migration[8.0]
  def change
    add_reference :temp_booking_requests, :m_class, null: false, foreign_key: true
    add_reference :booking_requests, :m_class, null: false, foreign_key: true
  end
end
