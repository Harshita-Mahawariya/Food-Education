# MClass Attachment Model
class MClassAttachment < ApplicationRecord
  belongs_to :m_class

  # Active Storage association for media attachments
  has_many_attached :media_attachments

  # Validations
  validates :m_class_id, presence: true
end
