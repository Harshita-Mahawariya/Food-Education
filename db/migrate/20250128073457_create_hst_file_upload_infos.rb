class CreateHstFileUploadInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :hst_file_upload_infos do |t|
      t.string :upload_filename
      t.string :uploaded_by
      t.string :module_name
      t.string :action_name
      t.text :error_response
      t.integer :total_records, default: 0
      t.integer :updated_count, default: 0
      t.integer :success_count, default: 0
      t.integer :failure_count, default: 0
      t.boolean :is_success, default: false

      t.timestamps
    end
  end
end
