class CreateDoneBookingSequences < ActiveRecord::Migration[8.0]
  def change
    create_table :done_booking_sequences do |t|
      t.date :booking_seq_date, null: false
      t.boolean :start_flag, default: false

      t.timestamps
    end
    add_index :done_booking_sequences, :booking_seq_date, unique: true
  end
end
