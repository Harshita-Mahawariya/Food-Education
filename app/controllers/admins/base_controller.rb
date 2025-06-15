# The base controller for application
class Admins::BaseController < ApplicationController
  before_action :authenticate_user_admin!
  layout 'application'
end
