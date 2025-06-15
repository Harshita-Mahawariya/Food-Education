FactoryBot.define do
  factory :m_class do
    class_number { Faker::Number.number(digits: 5) }
    class_name { 'Sample Class' }
    priority { Faker::Number.between(from: 1, to: 10) }
    time_required { "#{Faker::Number.between(from: 30, to: 120)} minutes" }
    class_content { Faker::Lorem.paragraph }
    detail_information_url { Faker::Internet.url }
    status { true }
    created_by { Faker::Number.number(digits: 2) }
    updated_by { Faker::Number.number(digits: 2) }
    person_in_charge { '1 person' }
    school_info_display { Faker::Lorem.sentence }
    slug { Faker::Internet.slug }

    # Add associations for m_category and m_class_type
    association :m_category
    association :m_class_type
  end
end
