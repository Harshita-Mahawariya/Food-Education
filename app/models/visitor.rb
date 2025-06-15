# Visitor model
class Visitor < ApplicationRecord
  has_many :booking_requests, foreign_key: :visitor_id, dependent: :destroy
end
