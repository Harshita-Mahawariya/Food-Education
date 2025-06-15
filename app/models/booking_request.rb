# Booking request
class BookingRequest < ApplicationRecord
  include FriendlySluggable # Slug implementation on booking request (Harshita - 11-03-2025)

  has_many :slot_bookings, dependent: :destroy
  belongs_to :m_class
  has_one :school_information, dependent: :destroy
  has_one :store_information, dependent: :destroy
  has_one :school_class_info, foreign_key: :booking_id, primary_key: :booking_id, dependent: :destroy
  has_many :question_answers, dependent: :destroy
  has_one :feedback, dependent: :destroy

  delegate :person_in_charge, :status, to: :m_class, allow_nil: true
  delegate :classes_count, to: :school_class_info, allow_nil: true

  # Enum to manage status of booking request (Harshita - 07-03-2025)
  enum :booking_request_status, {
    accepting: 1,          # 受付中
    in_progress: 2,        # 進行中
    waiting_for_feedback: 3, # フィードバック待ち
    completed: 4,          # 完了
    canceled: 5            # キャンセル
  }

  # Define the source attribute for friendly_id
  def slug_source
    :booking_id
  end
end
