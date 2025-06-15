# Migration to add identification id into otp table
class AddVisitorIdToOtps < ActiveRecord::Migration[8.0]
  def change
    add_column :otps, :shokuiku_visitor_id, :string
    add_column :otps, :booking_id, :string
  end
end
