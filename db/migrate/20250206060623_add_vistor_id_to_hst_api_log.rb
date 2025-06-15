class AddVistorIdToHstApiLog < ActiveRecord::Migration[8.0]
  def change
    add_column :hst_api_logs, :visitor_id, :integer
  end
end
