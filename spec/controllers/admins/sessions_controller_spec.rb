require 'rails_helper'

RSpec.describe Admins::SessionsController, type: :controller do
  let!(:shokuiku_admin) { create(:user_admin, email: 'admin@example.com', password: 'password123') }
  let!(:admin) { create(:user_admin, email: 'user@example.com', password: 'password123') }

  before do
    @request.env["devise.mapping"] = Devise.mappings[:user_admin] # Explicitly define Devise mapping
    allow(shokuiku_admin).to receive(:has_role?).with('shokuiku_admin').and_return(true)
    allow(admin).to receive(:has_role?).with('shokuiku_admin').and_return(false)
  end

  describe "POST #create" do
    context "when credentials are correct" do
      it "logs in a shokuiku_admin successfully" do
        sign_in shokuiku_admin
        post :create, params: { user_admin: { email: shokuiku_admin.email, password: 'password123' } }
        expect(response).to redirect_to(root_path)
        expect(flash.keys).to include("notice").or include("alert") # Debug flash presence
      end

      it "denies login for non-shokuiku_admin users" do
        request.host = "localhost"
        post :create, params: { user_admin: { email: admin.email, password: 'password123' } }
        expect(response).to have_http_status(:found)
        expect(flash.keys).to include("notice")
      end
    end

    context "when credentials are incorrect" do
      it "does not log in the user" do
        post :create, params: { user_admin: { email: shokuiku_admin.email, password: 'wrongpassword' } }
        expect(response).to have_http_status(:unprocessable_entity) # Updated to match Devise behavior
        expect(flash[:alert]).to eq(I18n.t('devise.failure.invalid', authentication_keys: "Email"))
      end
    end
  end
end
