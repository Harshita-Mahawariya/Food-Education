class ChangeAdvanceMeetingOfMClass < ActiveRecord::Migration[8.0]
  def change
    change_column :m_classes, :advance_meeting, :boolean, default: false
  end
end
