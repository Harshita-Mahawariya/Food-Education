# SessionsController
class Admins::SessionsController < Devise::SessionsController
  def create
    self.resource = warden.authenticate!(auth_options)
    # Check if the user has the shokuiku_admin role
    if [1, 2].include? resource.user_type
      # If the user is a shokuiku_admin, proceed with the login
      sign_in(resource_name, resource)
      set_flash_message(:notice, :signed_in)
      redirect_to root_path
    else
      # If the user is not a shokuiku_admin, sign them out and display a warning
      sign_out(resource)
      redirect_to new_user_admin_session_path, alert: I18n.t('devise.failure.role_failure')
    end
  end
end
