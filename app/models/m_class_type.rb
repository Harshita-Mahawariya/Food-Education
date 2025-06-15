# MClass type Model
class MClassType < ApplicationRecord
  has_many :m_classes, dependent: :destroy

  validates :type_name, presence: true
end
