# spec/factories/question_types.rb
FactoryBot.define do
  factory :question_type do
    questionaire_type { :text_box_integer }
  end
end
