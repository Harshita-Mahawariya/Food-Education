FactoryBot.define do
  factory :school_information do
    school_name { "Sample School" }
    school_name_furigana { "サンプルスクール" }
    post_code { "123-4567" }
    address { "123 Sample Street, Sample City" }
    telephone_number { "012-3456-7890" }
    person_in_charge { "John Doe" }
    person_in_charge_furigana { "ジョン・ドウ" }
  end
end