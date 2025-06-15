class CreateMUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :m_users do |t|
      t.string :name, null: false
      t.integer :created_by
      t.integer :updated_by
      t.timestamps
    end
  end
end
