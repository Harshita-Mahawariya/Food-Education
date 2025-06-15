class CreateVisitors < ActiveRecord::Migration[8.0]
  def change
    create_table :visitors do |t|
      t.string :ip_address, limit: 200
      t.string :referrer, limit: 400
      t.text :user_agent
      t.string :request_url, limit: 400
      t.boolean :is_mobile, default: false
      t.string :token, limit: 2048
      t.boolean :token_expired, default: false

      t.timestamps
    end
  end
end
