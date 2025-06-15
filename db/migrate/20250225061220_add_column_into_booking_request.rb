class AddColumnIntoBookingRequest < ActiveRecord::Migration[8.0]
  def change
    add_column :booking_requests, :memo, :text
    add_column :booking_requests, :meeting_url, :text
    add_column :booking_requests, :support, :text
  end
end
