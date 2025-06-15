FactoryBot.define do
  factory :shokuiku_otp do
    otp_code { rand(100000..999999) } # Generates a 6-digit random OTP
    email_address { "test@example.com" }
    expiry_time { 30.minutes.from_now } # Sets expiry time 30 minutes ahead
    status { false } # Default status
    visitor_id { SecureRandom.uuid } # Generates a unique visitor ID
  end
end
