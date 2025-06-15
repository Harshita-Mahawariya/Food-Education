FactoryBot.define do
  factory :m_user do
    name { Faker::Lorem.sentence(word_count: 1) }
  end
end
