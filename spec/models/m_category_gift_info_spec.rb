require 'rails_helper'
require 'spec_helper'

RSpec.describe MCategoryGiftInfo, type: :model do
  before(:all) do
    @m_category = FactoryBot.create(:m_category)
    @m_category_gift_info = FactoryBot.create(:m_category_gift_info, m_category: @m_category)
  end

  describe 'associations' do
    it { should belong_to(:m_category) }
    it { should have_one_attached(:present_image) }
  end

  describe 'validations' do
    context 'when present_image is attached' do
      it 'is valid with a PNG image' do
        expect(@m_category_gift_info).to be_valid
      end
    end

    context 'when present_image is not attached' do
      it 'is valid without an image' do
        m_category = MCategory.new
        category_gift_info = MCategoryGiftInfo.new(m_category: m_category)
        expect(category_gift_info).to be_valid
      end
    end
  end
end
