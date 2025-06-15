class CreateMClassSettings < ActiveRecord::Migration[6.0]
  def change
    create_table :m_class_settings do |t|
      t.integer :m_class_id, null: false
      t.string :meridian_time, null: false
      t.datetime :start_time, null: false
      t.datetime :end_time, null: false
      t.timestamps
    end

    add_index :m_class_settings, :m_class_id
    add_index :m_class_settings, :meridian_time
  end
end
