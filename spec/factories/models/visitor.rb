FactoryBot.define do
  factory :visitor do
    ip_address { "192.168.1.1" }
    referrer { "https://example.com" }
    user_agent { "Mozilla/5.0 (Windows NT 10.0; Win64; x64)" }
    request_url { "https://yourapp.com/home" }
    is_mobile { false }
    token { SecureRandom.hex(32) }  # Generates a unique 64-character token
    token_expired { false }
  end
end
