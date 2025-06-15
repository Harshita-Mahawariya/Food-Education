# DoneBooking Sequence
class DoneBookingSequence < ApplicationRecord
  # A class method that returns the status of the order number sequence
  def self.booking_sequence_status
    # Try to find a "done" entry for today's date in the database
    done_entry = DoneBookingSequence.find_by(booking_seq_date: Time.zone.today)

    # If there is a "done" entry for today and its start flag is true, return true
    return true if done_entry.try(:start_flag) == true

    # If there is no "done" entry for today or its start flag is false, reset the order number sequence
    SequenceBookingId.reset_booking_sequence

    return_flag = false
    # If there is a "done" entry for today, update its start flag to true and return true
    if done_entry.present?
      DoneBookingSequence.update_column('start_flag', true)
      return_flag = true
    # If there is no "done" entry for today, create one with a start flag of true and return true if creation was successful
    else
      return_flag = DoneBookingSequence.create(booking_seq_date: Time.zone.today, start_flag: true).present?
    end

    # retun value
    return_flag
  end
end
