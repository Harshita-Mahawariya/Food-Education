class AddPreliminaryDateToBookingRequests < ActiveRecord::Migration[8.0]
  def change
    add_column :slot_bookings, :preliminary_date, :date
  end
end
