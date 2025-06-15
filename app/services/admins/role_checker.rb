# Admin Role Checker for application
class Admins::RoleChecker
  def initialize(email)
    @admin = UserAdmin.find_by(email: email)
  end

  def shokuiku_admin_role?
    return false unless @admin

    @admin.has_role?('shokuiku_admin')
  end

  def access_to_upload_calendar?
    return false unless @admin

    [1, 2].include? @admin.user_type
  end
end
