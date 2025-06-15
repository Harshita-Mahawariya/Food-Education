# TempBookingRequest model
class TempBookingRequest < ApplicationRecord
  has_many :temp_slot_bookings, dependent: :destroy
  belongs_to :m_class
  has_one :temp_school_class_info, foreign_key: :booking_id, primary_key: :booking_id
end
