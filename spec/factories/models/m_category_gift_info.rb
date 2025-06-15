FactoryBot.define do
  factory :m_category_gift_info do
    present_contents { Faker::Lorem.paragraph }
    present_image { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'image/png') }
  end
end
