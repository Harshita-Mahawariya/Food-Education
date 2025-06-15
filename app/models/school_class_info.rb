# SchoolClassInfo
class SchoolClassInfo < ApplicationRecord
  belongs_to :school_information, foreign_key: :school_informations_id, optional: true
  belongs_to :booking_request, foreign_key: :booking_id, primary_key: :booking_id, optional: true

  def school_class_information
    {
      total_classes: classes_count,
      total_people: students_count
    }
  end
end
