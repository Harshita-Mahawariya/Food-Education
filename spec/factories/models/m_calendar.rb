FactoryBot.define do
  factory :m_calendar do
    set_date { Date.today }
    set_month { Date.today.beginning_of_month }
    is_am { true }
    is_pm { false }
  end
end
