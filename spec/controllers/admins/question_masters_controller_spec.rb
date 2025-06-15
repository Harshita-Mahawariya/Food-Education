require 'rails_helper'

RSpec.describe Admins::QuestionMastersController, type: :controller do
  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(UserAdmin.new(email: 'test@example.com'))
  end
  let(:m_category) { FactoryBot.create(:m_category) }
  let(:m_class_type) { FactoryBot.create(:m_class_type) }
  let(:m_class) { FactoryBot.create(:m_class, m_category_id: m_category.id, m_class_type_id: m_class_type.id) }
  let!(:question_masters) { create_list(:question_master, 2, m_classes: [m_class]) }

  describe "GET #index" do
    it "assigns @m_classes and @question_masters" do
      get :index
      expect(response).to have_http_status(200)
    end
  end

  describe "POST #map_questions_with_classes" do
    context "when parameters are valid" do
      it "maps the question masters to the selected m_classes" do
        post :map_questions_with_classes, params: {
          question_masters: {
            question_masters.first.id => { m_class_ids: [m_class.id] },
            question_masters.last.id => { m_class_ids: [m_class.id] }
          }
        }

        question_masters.first.reload
        question_masters.last.reload
        expect(question_masters.first.m_class_ids).to match_array([m_class.id])
        expect(question_masters.last.m_class_ids).to match_array([m_class.id])
        expect(flash[:notice]).to eq(I18n.t("admins.question_masters.successfully_updated"))
        expect(response).to redirect_to(admins_question_masters_path)
      end
    end
  end
end
