FactoryBot.define do
    factory :feedback do
      content { Faker::Lorem.sentence(word_count: 10) }
      overall_satisfaction_rating { Faker::Number.between(from: 1, to: 5) }
      student_interest_rating      { Faker::Number.between(from: 1, to: 5) }
      easy_to_understand_rating    { Faker::Number.between(from: 1, to: 5) }
      approved { false }
      allow_to_show { false }

      association :booking_request
    end
  end
