class AddPriorityToActiveStorageAttachments < ActiveRecord::Migration[8.0]
  def change
    add_column :active_storage_attachments, :priority, :integer, default: 0
    add_column :active_storage_attachments, :deleted, :boolean, default: false
  end
end
