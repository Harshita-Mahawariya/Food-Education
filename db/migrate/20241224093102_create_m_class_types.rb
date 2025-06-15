class CreateMClassTypes < ActiveRecord::Migration[8.0]
  def change
    create_table :m_class_types do |t|
      t.string :type_name
      t.integer :created_by
      t.integer :updated_by

      t.timestamps
    end
  end
end
