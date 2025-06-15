# SlotBooking
class SlotBooking < ApplicationRecord
  belongs_to :booking_request
  has_many :user_admin_slot_bookings
  has_many :user_admins, through: :user_admin_slot_bookings

  scope :with_formatted_booking_date, lambda {
    select("slot_bookings.*, TO_CHAR(booking_date, 'YYYY-MM-DD') AS formatted_booking_date")
  }

  # You can also define a method to fetch the formatted date
  def formatted_booking_date
    read_attribute(:formatted_booking_date)
  end

  # Enum to manage status of slot booking (Harshita - 07-03-2025)
  enum :slot_booking_status, {
    not_approved: 1, # 未承認
    waiting_for_prior_meeting: 2, # 事前打合せ待ち
    waiting_for_class: 3, # 授業待ち
    waiting_for_feedback: 4, # フィードバック待ち
    completed: 5 # 完了
  }
end
