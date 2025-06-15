class CreateMCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :m_categories do |t|
      t.integer :category_code, null: false
      t.string :category_name, null: false
      t.string :subtitle
      t.text :other_comments
      t.integer :priority
      t.boolean :status, default: 1, null: false
      t.text :other_contents
      t.integer :created_by, null: true
      t.integer :updated_by, null: true

      t.timestamps
    end
  end
end
