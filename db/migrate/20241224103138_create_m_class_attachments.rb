class CreateMClassAttachments < ActiveRecord::Migration[8.0]
  def change
    create_table :m_class_attachments do |t|
      t.references :m_class, null: false, foreign_key: true

      t.timestamps
    end
  end
end
