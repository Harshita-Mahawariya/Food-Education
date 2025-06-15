# The user admin model for the application
class UserAdmin < Admin
  self.table_name = 'admins'
  # Devise modules
  devise :database_authenticatable, :registerable, :recoverable, :rememberable, :validatable
  has_many :login_activities, as: :user_admin
  has_many :user_admin_slot_bookings
  has_many :slot_bookings, through: :user_admin_slot_bookings

  ## Append firstname and lastname
  def fullname
    "#{lastname} #{firstname}"
  end
end
