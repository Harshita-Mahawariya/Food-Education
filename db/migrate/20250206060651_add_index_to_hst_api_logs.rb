class AddIndexToHstApiLogs < ActiveRecord::Migration[8.0]
  def change
    add_index :hst_api_logs, :visitor_id
  end
end
