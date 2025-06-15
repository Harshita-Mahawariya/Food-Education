# Admins DashboardController
class Admins::DashboardController < Admins::BaseController
  before_action :authenticate_user_admin!
  def index; end
end
