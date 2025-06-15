class AddSlugToCatgeoryClassTable < ActiveRecord::Migration[8.0]
  def change
    add_column :m_categories, :slug, :string
    add_index :m_categories, :slug, unique: true
    add_column :m_classes, :slug, :string
    add_index :m_classes, :slug, unique: true
  end
end
