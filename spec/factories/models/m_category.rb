FactoryBot.define do
  factory :m_category do
    category_code { Faker::Number.between(from: 1, to: 100) }
    category_name { Faker::Lorem.sentence(word_count: 1) }
    subtitle { Faker::Lorem.sentence(word_count: 3) }
    other_comments { Faker::Lorem.paragraph }
    priority { 1 }
    status { Faker::Boolean.boolean }
    other_contents { Faker::Lorem.paragraph }

    banner_image { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'image/png') }

    # m_category_gift_info {FactoryBot.create(:m_category_gift_info)}
  end
end
