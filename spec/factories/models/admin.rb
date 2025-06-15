FactoryBot.define do
  factory :admin do
    email { 'test@example.com' }
    password { 'Test@123' }
    password_confirmation { 'Test@123' }
  end
end
