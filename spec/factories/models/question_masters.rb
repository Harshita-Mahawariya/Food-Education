# spec/factories/question_masters.rb
FactoryBot.define do
  factory :question_master do
    question_text { "Sample Question Master" }
    status { true }
    association :question_type
  end
end
