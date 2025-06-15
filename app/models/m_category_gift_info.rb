# MCategory Gift Info Model
class MCategoryGiftInfo < ApplicationRecord
  belongs_to :m_category
  has_one_attached :present_image

  validate :present_image_format

  private

  def present_image_format
    return unless present_image.attached?
    return if present_image.filename.extension.in?(%w[png])

    errors.add(:present_image, :present_image_extension)
  end
end
