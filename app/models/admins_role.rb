# Admin Role Model
class AdminsRole < ApplicationRecord
  belongs_to :admin
  belongs_to :role
end
