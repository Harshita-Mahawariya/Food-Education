class CreateHstApiLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :hst_api_logs do |t|
      t.string :called_api_name, limit: 20, null: :false
      t.text :request_params
      t.text :response_params
      t.string :request_url, limit: 200, null: :false
      t.string :user_agent
      t.string :ip_addess, limit: 20

      # Indexes
      t.index :called_api_name
      t.index :request_url

      t.timestamps
    end
  end
end
