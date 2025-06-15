class UpdateMClassSettings < ActiveRecord::Migration[8.0]
  def change
    change_table :m_class_settings do |t|
      # Remove the old fields
      t.remove :start_time, :end_time, :meridian_time

      # Add the new fields as required
      t.time :start_time
      t.time :end_time
      t.string :meridian_time
      t.string :panel
    end
  end
end
