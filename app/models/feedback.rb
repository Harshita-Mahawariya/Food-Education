# Feedback Model
class Feedback < ApplicationRecord
  belongs_to :booking_request

  has_one :slot_booking, through: :booking_request # Add this if SlotBooking stores booking_date
  has_one :school_information, through: :booking_request
  has_one :m_class, through: :booking_request
  has_one :m_category, through: :m_class

  # Through booking_request, we can access the associated school_information.

  # Access the m_class (and from that, the m_category) via the booking_request.

  validates :overall_satisfaction_rating, :student_interest_rating, :easy_to_understand_rating, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }

  delegate :classes_count, :students_count, to: :booking_request, allow_nil: true
  delegate :school_name, :post_code, :address, :telephone_number, to: :school_information, allow_nil: true
  delegate :id, :time_required, :status, :class_name, to: :m_class, prefix: true, allow_nil: true
  delegate :category_name, to: :m_category, allow_nil: true
end
