# MUser Model
class MUser < ApplicationRecord
  validates :name, presence: true, uniqueness: true
end
