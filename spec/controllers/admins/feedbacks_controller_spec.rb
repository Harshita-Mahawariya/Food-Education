require 'rails_helper'
require 'spec_helper'

RSpec.describe Admins::FeedbacksController, type: :controller do
  include Warden::Test::Helpers

  before do
    allow(controller).to receive(:authenticate_user_admin!).and_return(true)
    allow(controller).to receive(:current_user_admin).and_return(UserAdmin.new(email: 'admin@example.com'))
  end

  let!(:m_category)      { create(:m_category) }
  let!(:m_class)         { create(:m_class, m_category: m_category) }
  let!(:booking_request) { create(:booking_request, m_class: m_class) }
  let!(:feedback)        { create(:feedback, booking_request: booking_request) }

  let(:valid_params) do
    {
      id: feedback.id,
      feedback: {
        content: "Updated feedback",
        overall_satisfaction_rating: 4,
        student_interest_rating: 3,
        easy_to_understand_rating: 5,
        approved: true,
        allow_to_show: true
      }
    }
  end

  let(:invalid_params) do
    {
      id: feedback.id,
      feedback: { content: "" } # Invalid content
    }
  end

  describe "GET /admins/feedbacks/:id" do
    context "when feedback exists" do
      it "returns feedback details" do
        get :show, params: { id: feedback.id }
        expect(response).to have_http_status(:ok)
      end
    end
  end

  describe "PATCH /admins/feedbacks/:id" do
    context "with valid parameters" do
      it "updates the feedback and returns success" do
        patch :update, params: valid_params
        feedback.reload
        expect(feedback.content).to eq("Updated feedback")
        expect(response).to have_http_status(:found) # 302 Redirect on success
      end
    end
  end
end
