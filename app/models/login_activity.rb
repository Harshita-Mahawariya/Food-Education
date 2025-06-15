# Login Activity Model
class LoginActivity < ApplicationRecord
  self.abstract_class = true
  connects_to database: { writing: :admin }
  belongs_to :user_admin, polymorphic: true, optional: true
end
