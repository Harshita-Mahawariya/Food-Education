FactoryBot.define do
  factory :booking_request do
    booking_id { SecureRandom.uuid } # Generates a unique identifier
    visitor_id { rand(1000..9999).to_s } # Random number as string for visitor_id
  end
end