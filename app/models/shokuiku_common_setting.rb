# Common setting model for application
class ShokuikuCommonSetting < ApplicationRecord
  validates_presence_of :created_by, :updated_by
end
