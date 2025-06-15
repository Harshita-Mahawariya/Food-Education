class CreateUserAdminSlotBookings < ActiveRecord::Migration[8.0]
  def change
    create_table :user_admin_slot_bookings do |t|
      t.integer :user_admin_id
      t.references :slot_booking, null: false, foreign_key: true
      t.timestamps
    end
  end
end
