# The admin model for the application
class Admin < ApplicationRecord
  self.abstract_class = true
  connects_to database: { writing: :admin }
  rolify

  has_many :m_calendars, foreign_key: 'user_admin_id'

  scope :recent, -> { order(updated_at: :desc) }

  def fullname
    "#{lastname} #{firstname}"
  end

  def remember_me
    true
  end
end
