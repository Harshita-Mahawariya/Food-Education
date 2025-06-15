FactoryBot.define do
  factory :shokuiku_common_setting do
    created_by {1}
    updated_by {1}
    key {"classes_count"}
    min_range {1}
    max_range {10}
  end
end