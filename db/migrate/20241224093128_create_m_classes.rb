class CreateMClasses < ActiveRecord::Migration[8.0]
  def change
    create_table :m_classes do |t|
      t.integer :class_number
      t.string :class_name
      t.integer :priority
      t.references :m_category, null: false, foreign_key: true
      t.string :time_required
      t.text :class_content
      t.string :detail_information_url
      t.boolean :status
      t.references :m_class_type, null: false, foreign_key: true
      t.integer :created_by
      t.integer :updated_by

      t.timestamps
    end
  end
end
