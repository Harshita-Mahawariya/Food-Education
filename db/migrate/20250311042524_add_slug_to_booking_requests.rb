class AddSlugToBookingRequests < ActiveRecord::Migration[8.0]
  def change
    add_column :booking_requests, :slug, :string
    add_index :booking_requests, :slug, unique: true
  end
end
