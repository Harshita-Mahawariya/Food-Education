class AddStatusToBookingRequests < ActiveRecord::Migration[8.0]
  def change
    add_column :booking_requests, :booking_request_status, :integer, default: 1, null: false
  end
end
