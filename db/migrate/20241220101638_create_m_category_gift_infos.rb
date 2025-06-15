class CreateMCategoryGiftInfos < ActiveRecord::Migration[8.0]
  def change
    create_table :m_category_gift_infos do |t|
      t.belongs_to :m_category, null: false, foreign_key: true
      t.text :present_contents
      t.timestamps
    end
  end
end
