class ChangeLimitOfCalledApiNameOfHstApiLog < ActiveRecord::Migration[8.0]
  def change
    change_column :hst_api_logs, :called_api_name, :string, limit: 100
  end
end
