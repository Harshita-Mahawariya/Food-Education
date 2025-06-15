class CreateMCalendars < ActiveRecord::Migration[8.0]
  def change
    create_table :m_calendars do |t|
      t.belongs_to :m_user, null: false, foreign_key: true
      t.date :set_date
      t.string :set_month
      t.boolean :is_am
      t.boolean :is_pm
      t.integer :created_by
      t.integer :updated_by

      t.timestamps
    end
  end
end
