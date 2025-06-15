# TempSchoolClassInfo
class TempSchoolClassInfo < ApplicationRecord
  belongs_to :temp_booking_request, foreign_key: :booking_id, primary_key: :booking_id
end
