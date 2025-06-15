FactoryBot.define do
  factory :slot_booking do
    booking_date { DateTime.now}
    slot_time { "10:00 AM - 11:00 AM" }
  end
end
