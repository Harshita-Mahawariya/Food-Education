class CreateSequenceBookingIds < ActiveRecord::Migration[8.0]
  def up
    execute "CREATE SEQUENCE sequence_booking_id START WITH 1 INCREMENT BY 1 MINVALUE 1 NO MAXVALUE CYCLE;"
  end

  def down
    execute "DROP SEQUENCE sequence_booking_id"
  end
end
