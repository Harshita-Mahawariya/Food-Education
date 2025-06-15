# Concerns are used to share reusable logic in a structured way while keeping controllers clean.
module UserAdminConcern
  extend ActiveSupport::Concern

  private

  # Sets the admin user who created and updated the record.
  # This ensures proper tracking of changes.
  def set_admin(record, current_user)
    record.created_by = current_user.id
    record.updated_by = current_user.id
  end
end
