class ChangeMUserToUserAdminInMCalendars < ActiveRecord::Migration[8.0]
  def change
    # Rename the column
    rename_column :m_calendars, :m_user_id, :user_admin_id

    # Remove the old foreign key
    remove_foreign_key :m_calendars, :m_users

    # Do NOT add a new foreign key because the referenced table is in another database
  end
end
