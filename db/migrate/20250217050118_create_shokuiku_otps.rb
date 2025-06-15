class CreateShokuikuOtps < ActiveRecord::Migration[8.0]
  def change
    create_table :shokuiku_otps do |t|
      t.bigint :otp_code
      t.string :email_address
      t.timestamp :expiry_time, null: false, default: -> { 'CURRENT_TIMESTAMP + INTERVAL \'30 minutes\'' }
      t.boolean :status
      t.string :visitor_id

      t.timestamps
    end
  end
end
