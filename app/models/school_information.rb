# SchoolInformation
class SchoolInformation < ApplicationRecord
  has_many :school_class_infos, foreign_key: :school_informations_id # Corrected Foreign Key
  belongs_to :booking_request

  def school_details
    {
      school_name: school_name,
      postal_code: post_code,
      address: address,
      school_phone_number: telephone_number
    }
  end
end
