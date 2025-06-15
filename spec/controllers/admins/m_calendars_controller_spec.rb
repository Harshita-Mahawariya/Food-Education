require 'rails_helper'
require 'spec_helper'

RSpec.describe Admins::MCalendarsController, type: :controller do
  include Warden::Test::Helpers

  let!(:shokuiku_admin) { create(:user_admin, email: "test@vebuin.com") }
  let!(:file) { fixture_file_upload('sample_file_for_import.xlsx', 'text/xlsx; charset=shift_jis') }
  let!(:file_type) { "ShokuikuCalendar" }
  let(:admin) { Admin.new(email: 'test@example.com', password: "Test@123", password_confirmation: "Test@123") }
  let(:valid_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/sample_valid.csv'), 'text/csv') }
  let(:invalid_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/sample_invalid.csv'), 'text/csv') }
  let(:missing_headers_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/sample_missing_headers.csv'), 'text/csv') }
  let(:utf_invalid_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/utf_invalid.csv'), 'text/csv') }
  let(:png_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'png/jpeg') }

  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(shokuiku_admin)
    create(:import_file_column, :email_column)
    create(:import_file_column, :date_column)
    create(:import_file_column, :am_column)
    create(:import_file_column, :pm_column)
    allow(HstFileUploadInfo).to receive(:save_hst_file_info).and_call_original  # Allow real method execution
  end

  describe 'GET #index' do
    context 'when calendar data is present' do
      it 'when index data not found' do
        get :index
        expect(response).to have_http_status(200)
      end
    end
  end

  describe 'GET #new' do
    context 'when calendar is initialized' do
      it 'returns an HTTP 200 status code' do
        get :new
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'PUT #edit' do
    context 'when calendar is initialized' do
      it 'returns an HTTP 200 status code' do
        user = create(:user_admin)
        calendar = create(:m_calendar, user_admin_id: user.id)
        put :edit, params: { id: calendar.id }
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'POST #create' do
    context 'create post data' do
      it 'create with right params' do
        user = FactoryBot.create(:m_user)
        user2 = FactoryBot.create(:m_user)
        params = {
          "schedule" => {
            "2024-10-01" => {
              "1" => { "user_id" => user.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" }
            },
            "2024-10-02" => {
              "1" => { "user_id" => user.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" }
            }
          }
        }
        post :create, params: params
        expect(response).to have_http_status(302)
      end
      it 'create with invalid params' do
        user = FactoryBot.create(:m_user)
        user2 = FactoryBot.create(:m_user)
        params = {
          "schedule" => {
            "2024-10-01" => {
              "1" => { "user_id" => user.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => nil }
            },
            "2024-10-02" => {
              "1" => { "user_id" => user.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" }
            }
          }
        }
        post :create, params: params
        expect(response).to have_http_status(302)
      end
    end
  end

  describe 'PUT #update' do
    context 'update post data' do
      it 'update with right params' do
        user1 = create(:user_admin, email: "test1@vebuin.com", user_type: 1)
        user2 = create(:user_admin, email: "test2@vebuin.com", user_type: 2)
        params = {
          "schedule" => {
            "2024-10-01" => {
              "1" => { "user_id" => user1.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" }
            },
            "2024-10-02" => {
              "1" => { "user_id" => user1.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" }
            }
          }
        }
        patch :update, params: params
        expect(response).to have_http_status(302)
      end
      it 'update with invalid params' do
        user1 = create(:user_admin, email: "test1@vebuin.com", user_type: 1)
        user2 = create(:user_admin, email: "test2@vebuin.com", user_type: 2)
        params = {
          "schedule" => {
            "2024-10-01" => {
              "1" => { "user_id" => user1.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-01", "is_am" => "true", "is_pm" => "true" }
            },
            "2024-10-02" => {
              "1" => { "user_id" => user1.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" },
              "2" => { "user_id" => user2.id, "date" => "2024-10-02", "is_am" => "true", "is_pm" => "true" }
            }
          }
        }
        patch :update, params: params
        expect(response).to have_http_status(302)
      end
    end
  end

  describe 'GET #download_sample_file' do
    it 'downloads the sample file with the current filename and content type' do
      get :download_sample_file

      expect(response).to have_http_status(200)

      # Ensure the response is a file download
      expect(response.headers['Content-type']).to include("text/xlsx; charset=shift_jis")
      expect(CGI.unescape(response.headers['Content-Disposition'])).to include("attachment; filename=\"??????????_????????.xlsx\"; filename*=UTF-8''食育ユーザーカレンダ_サンプルファイル.xlsx")
    end
  end

  describe 'POST #import' do
    context 'If the file is valid' do
      it 'imports the file successfully and updates instance variables' do
        expect {
          post :import, params: { m_calendars: { excel_file: file } }
        }.to change { MCalendar.count }.by(32)  # Since 32 records are there in the sample file uploaded

        expect(response).to have_http_status(200)

        # Checking instance variables
        expect(assigns(:success_records)).to be_present
        expect(assigns(:updated_records)).to be_empty
        expect(assigns(:errors)).to be_empty  # No errors expected

        # Checking database updates
        expect(MCalendar.where(set_month: "2025/01").count).to eq(31)

        # Ensure HstFileUploadInfo entry is created
        expect(HstFileUploadInfo.count).to eq(1)
        expect(HstFileUploadInfo).to have_received(:save_hst_file_info).once
      end

      it 'creates a file upload history with correct attributes' do
        expect {
          post :import, params: { m_calendars: { excel_file: file } }
        }.to change { HstFileUploadInfo.count }.by(1)

        history = HstFileUploadInfo.last
        expect(history.success_count).to eq(assigns(:success_records).count)
        expect(history.failure_count).to eq(assigns(:errors).count)
        expect(history.updated_count).to eq(assigns(:updated_records).count)
        expect(history.total_records).to eq(history.success_count + history.failure_count + history.updated_count)
      end
    end
  end
end
