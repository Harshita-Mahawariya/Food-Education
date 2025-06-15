class RenameNumberOfUsersToNumberOfClasesOfSlotBooking < ActiveRecord::Migration[8.0]
  def change
    rename_column :slot_bookings, :number_of_users, :number_of_classes
    rename_column :temp_slot_bookings, :number_of_users, :number_of_classes
  end
end
