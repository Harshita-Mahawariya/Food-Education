# MClass Setting Model
class MClassSetting < ApplicationRecord
  self.table_name = 'm_class_settings' # Explicitly set the correct table name
  belongs_to :m_class

  validates :m_class_id, presence: true
  validates :meridian_time, presence: true

  scope :with_time_settings, -> { where.not(start_time: nil, end_time: nil) }
  scope :for_meridian, ->(meridian) { where(meridian_time: meridian) }
  scope :ordered_by_panel, -> { order(:panel) }
end
