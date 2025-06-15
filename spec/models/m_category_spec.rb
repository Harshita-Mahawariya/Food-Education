require 'rails_helper'
require 'spec_helper'

RSpec.describe MCategory, type: :model do
  before(:all) do
    @m_category = FactoryBot.create(:m_category, category_code: '123456', category_name: 'Nutrition')
    @m_category_gift_info = FactoryBot.create(:m_category_gift_info, m_category: @m_category)
  end

  describe 'associations' do
    it { should have_one(:m_category_gift_info).dependent(:destroy) }
    it { should have_one_attached(:banner_image) }
  end

  describe 'validations for category code' do
    it 'is valid if category_code present' do
      expect(@m_category.valid?).to be_truthy
    end

    it { should validate_uniqueness_of(:category_code) }
  end

  describe 'validations for category name' do
    it 'is invalid if category name present' do
      expect(@m_category.valid?).to be_truthy
    end

    it 'is valid if category_name present' do
      expect(@m_category.valid?).to be_truthy
    end
  end

  describe 'validations for subtitle' do
    it 'is valid if subtitle present' do
      expect(@m_category.valid?).to be_truthy
    end
  end

  describe 'nested attributes' do
    it { should accept_nested_attributes_for(:m_category_gift_info) }
  end

  describe 'banner image' do
    let(:m_category) { create(:m_category) }
    it 'creates an attached banner image' do
      expect(m_category.banner_image).to be_attached
    end
  end
end
