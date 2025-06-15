FactoryBot.define do
  factory :user_admin do
    email { Faker::Internet.email }
    password { "password123" }
    user_type { 1 }
  end
end
