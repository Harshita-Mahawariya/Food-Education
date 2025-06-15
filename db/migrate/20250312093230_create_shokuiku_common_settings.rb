class CreateShokuikuCommonSettings < ActiveRecord::Migration[8.0]
  def change
    create_table :shokuiku_common_settings do |t|
      t.timestamps
      t.string :key
      t.string :value
      t.integer :min_range
      t.integer :max_range
      t.string :description
      t.integer :created_by
      t.integer :updated_by
    end
  end
end
