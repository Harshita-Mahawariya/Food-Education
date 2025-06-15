class CategoryPriorityDefaultValue < ActiveRecord::Migration[8.0]
  def change
    remove_column :m_categories, :priority, :integer
    add_column :m_categories, :priority, :integer, null: false, default: 0
  end
end
