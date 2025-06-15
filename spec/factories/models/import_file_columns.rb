FactoryBot.define do
  factory :import_file_column do
    file_type { "ShokuikuCalendar" }
    allow_empty { false }
    validate_col_value { [] }
    sample_value { "Sample Data" }

    trait :email_column do
      display_column_name { "メール" }
      db_column_name { "user_admin_id" }
      data_type { "string" }
      max_length { 200 }
      display_order { 1 }
      is_reference { true }
      column_model_name { "UserAdmin" }
      reference_column { "email" }
      sample_value { "1" }
    end

    trait :date_column do
      display_column_name { "日付(YYYY/MM/DD)" }
      db_column_name { "set_date" }
      data_type { "string" }
      max_length { 200 }
      display_order { 2 }
      is_reference { false }
      sample_value { "2025/05/13" }
    end

    trait :am_column do
      display_column_name { "AM" }
      db_column_name { "is_am" }
      data_type { "boolean" }
      max_length { nil }
      display_order { 3 }
      is_reference { false }
      sample_value { "〇" }
    end

    trait :pm_column do
      display_column_name { "PM" }
      db_column_name { "is_pm" }
      data_type { "boolean" }
      max_length { nil }
      display_order { 4 }
      is_reference { false }
      sample_value { "✕" }
    end
  end
end
