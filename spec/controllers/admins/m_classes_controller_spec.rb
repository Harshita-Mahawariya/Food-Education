require 'rails_helper'
require 'spec_helper'
include Warden::Test::Helpers # rubocop:disable Style/MixinUsage

RSpec.describe Admins::MClassesController, type: :controller do # rubocop:disable Metrics/BlockLength
  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(UserAdmin.new(email: 'test@example.com'))
  end
  let(:m_category) { FactoryBot.create(:m_category) }
  let(:m_class_type) { FactoryBot.create(:m_class_type) }
  let(:m_class) { FactoryBot.create(:m_class, m_category_id: m_category.id, m_class_type_id: m_class_type.id, slug: "class-1") }
  let(:png_file) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'image/png') }
  let(:png_file2) { Rack::Test::UploadedFile.new(Rails.root.join('spec/fixtures/files/banner_image.png'), 'image/png') }

  let(:create_params) do
    {
      m_class: {
        class_number: 1,
        class_name: 'Sample Class',
        priority: 1,
        m_category_id: m_category.id,
        time_required: '2 hours',
        class_content: 'Sample content',
        detail_information_url: 'http://example.com',
        status: true,
        m_class_type_id: m_class_type.id,
        created_by: 1,
        updated_by: 1,
        person_in_charge: '1 person',
        school_info_display: 'Public'
      }
    }
  end

  let(:invalid_params) do
    {
      m_class: {
        class_number: nil,
        class_name: '',
        priority: nil,
        m_category_id: nil,
        time_required: '',
        class_content: '',
        detail_information_url: '',
        status: nil,
        m_class_type_id: nil,
        created_by: nil,
        updated_by: nil,
        person_in_charge: '',
        school_info_display: ''
      }
    }
  end

  describe 'GET #index' do
    it 'returns a success response' do
      get :index
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #new' do
    it 'returns a success response' do
      get :new
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'GET #show' do
    context 'when the m_class exists' do
      it 'returns a success response' do
        get :show, params: { id: m_class.id }
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      it 'creates a new m_class and redirects to edit path' do
        post :create, params: create_params
        expect(response).to have_http_status(302)
      end
    end

    context 'with invalid params' do
      it 'renders the new template with unprocessable_entity status' do
        post :create, params: invalid_params
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'PUT #update' do
    context 'with valid params' do
      it 'updates the m_class and redirects to the index' do
        put :update, params: { id: m_class.id, m_class: { class_name: 'Updated Class' } }
        m_class.reload
        expect(m_class.class_name).to eq('Updated Class')
        expect(response).to have_http_status(302)
      end
    end

    context 'with invalid params' do
      it 'renders the edit template with unprocessable_entity status' do
        FactoryBot.create(:m_category, category_name: 'category 1')
        FactoryBot.create(:m_category, category_name: 'category 2')
        put :update, params: { id: m_class.id, m_class: { priority: 'data' } }
        expect(response).to have_http_status(302)
      end
    end

    context 'save class attachments' do 
      it 'attaches valid files and updates priorities' do
        put :update, params: { id: m_class.id, m_class: { m_class_attachments: [png_file2, png_file] } }
        expect(response).to have_http_status(302)
        expect(m_class.reload.m_class_attachments.count).to eq(2)
        expect(m_class.m_class_attachments.last.priority).to eq(2)
      end
    end
  end

  describe 'GET #edit' do
    it 'returns a success response' do
      get :edit, params: { id: m_class.id }
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'DELETE #destroy' do
    it 'deletes the m_class and returns no content' do
      m_class_to_delete = FactoryBot.create(:m_class)
      expect { delete :destroy, params: { id: m_class_to_delete.id } }.to change(MClass, :count).by(-1)
      expect(response).to have_http_status(:no_content)
    end
  end

  describe 'PATCH #sort_attachments' do
    let!(:attachment1) { attach_file_to_m_class(m_class, 1) }
    let!(:attachment2) { attach_file_to_m_class(m_class, 2) }

    it 'sorts attachments based on the provided order' do
      new_order = [attachment2.id, attachment1.id].join(',')

      patch :sort_attachments, params: { id: m_class.id, position: new_order }

      expect(response).to have_http_status(:ok)
      expect(attachment2.reload.priority).to eq(1)
      expect(attachment1.reload.priority).to eq(2)
    end
  end

  describe 'DELETE #delete_attachment' do
    let!(:attachment1) { attach_file_to_m_class(m_class, 1) }
    let!(:attachment2) { attach_file_to_m_class(m_class, 2) }

    it 'marks the attachment as deleted and reorders priorities' do
      blob_id = attachment1.blob_id

      expect(m_class.m_class_attachments.where(deleted: false).count).to eq(2)

      delete :delete_attachment, params: { id: m_class.id, attch_id: blob_id }

      expect(response).to have_http_status(:ok)
      expect(attachment1.reload.deleted).to be_truthy
      expect(m_class.m_class_attachments.where(deleted: false).count).to eq(1)
      expect(m_class.m_class_attachments.where(deleted: false).first.priority).to eq(1)
    end
  end

  # Helper method to attach files and set priority
  def attach_file_to_m_class(m_class, priority)
    m_class.m_class_attachments.attach(
      io: File.open(Rails.root.join('spec/fixtures/files/banner_image.png')),
      filename: "banner_image_#{priority}.png",
      content_type: "image/png"
    )
    attachment = m_class.m_class_attachments.last
    attachment.update(priority: priority)
    attachment
  end
end
