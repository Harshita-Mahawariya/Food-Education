require 'rails_helper'
require 'spec_helper'

RSpec.describe Admins::MCategoriesController, type: :controller do
  include Warden::Test::Helpers
  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(UserAdmin.new(email: 'test@example.com'))
  end
  let(:admin) { Admin.new(email: 'test@example.com', password: "Test@123", password_confirmation: "Test@123") }
  let(:png_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'png/jpeg') }

  let(:invalid_params) do
    {
      m_category: {
        category_code: nil,
        category_name: "Sample Category",
        subtitle: "Sample Subtitle",
        banner_image: png_file,
        other_comments: "Additional comments",
        priority: 1,
        remove_banner_image: false,
        status: "active",
        other_contents: "Some other content",
        m_category_gift_info_attributes: {
          present_image: png_file,
          present_contents: "Gift information content",
          remove_present_image: false,
          _destroy: false
        }
      }
    }
  end

  let(:valid_params) do
    {
      m_category: {
        category_code: "CAT001",
        category_name: "Sample Category",
        subtitle: "Sample Subtitle",
        banner_image: png_file,
        other_comments: "Additional comments",
        priority: 1,
        status: "active",
        remove_banner_image: false,
        other_contents: "Some other content",
        m_category_gift_info_attributes: {
          present_image: png_file,
          present_contents: "Gift information content",
          remove_present_image: false,
          _destroy: false
        }
      }
    }
  end

  describe 'GET #index' do
    it 'returns a success response' do
      FactoryBot.create(:m_category)
      get :index
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET#new' do
    it 'returns an HTTP 200 status code' do
      get :new
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #show' do
    it 'returns a success response' do
      m_category = FactoryBot.create(:m_category)
      get :show, params: { id: m_category.id }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #delete' do
    it 'returns a success response' do
      m_category = FactoryBot.create(:m_category)
      delete :destroy, params: { id: m_category.id }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST #create' do
    it 'creates a new category and returns status :created' do
      post :create, params: valid_params
      expect(response).to have_http_status(:found)
    end
    it 'does not create a new category and returns status :unprocessable_entity' do
      post :create, params: invalid_params
      expect(response).to have_http_status(:unprocessable_entity)
    end
  end

  describe 'PUT #edit' do
    it "find a category to edit" do
      m_category = FactoryBot.create(:m_category)
      get :edit, params: { id: m_category.id }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'PUT #update' do
    it 'updates a category and returns status :ok' do
      m_category = FactoryBot.create(:m_category)

      put :update, params: valid_params.merge(id: m_category.id)

      m_category.reload
      expect(response).to have_http_status(:found)
    end
  end
end
