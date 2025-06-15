class AddOpinionAndAllowAdminToDisplayToFeedbacks < ActiveRecord::Migration[8.0]
  def change
    add_column :feedbacks, :opinion, :text
    add_column :feedbacks, :allow_admin_to_display, :boolean, default: false
  end
end
