#  Mid model for has many through
class UserAdminSlotBooking < ApplicationRecord
  belongs_to :user_admin, class_name: 'UserAdmin', foreign_key: 'user_admin_id', optional: true
  belongs_to :slot_booking
end
