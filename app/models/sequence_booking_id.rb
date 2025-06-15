# SequenceBookingID
class SequenceBookingId < ApplicationRecord
  # A class method that gets the next value from a sequence called "sequence_booking_id"
  def self.next_booking_sequence
    # Execute a SQL query to get the next value from the sequence and convert it to a string with leading zeros
    next_id = ActiveRecord::Base.connection.exec_query("SELECT to_char(nextval('sequence_booking_id'), 'fm0000') AS booking_seq")
    # Get the order sequence value from the result of the SQL query and return it
    next_id[0].try(:[], 'booking_seq')
  end

  # A class method that resets the "sequence_booking_id" sequence to start at 1
  def self.reset_booking_sequence
    # Execute a SQL query to reset the sequence to start at 1
    ActiveRecord::Base.connection.execute('ALTER SEQUENCE sequence_booking_id RESTART WITH 1')
  end
end
