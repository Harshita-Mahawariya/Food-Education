class AddBookingYearToBookingSequence < ActiveRecord::Migration[8.0]
  def change
    add_column :done_booking_sequences, :booking_year, :string
    remove_column :done_booking_sequences, :booking_seq_date
  end
end
