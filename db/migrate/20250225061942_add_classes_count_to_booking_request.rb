class AddClassesCountToBookingRequest < ActiveRecord::Migration[8.0]
  def change
    add_column :booking_requests, :classes_count, :integer, default: 0
    add_column :booking_requests, :students_count, :integer, default: 0
  end
end
