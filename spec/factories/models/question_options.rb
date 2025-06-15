# spec/factories/question_options.rb
FactoryBot.define do
  factory :question_option do
    option_text { "Sample Option" }
    association :question_master
  end
end
