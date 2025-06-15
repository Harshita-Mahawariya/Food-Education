# MCategory Model
class MCategory < ApplicationRecord
  # Including the FriendlySluggable concern to adhere to the DRY principle. This module encapsulates all the shared logic related to:
  # - FriendlyId configuration
  # - Slug generation and updates
  # - Custom slug normalization (supporting Japanese characters)
  # - Callbacks to handle slug regeneration when the associated name changes
  # By including this concern, we ensure that these functionalities are reused across multiple models
  # without repeating the same code, making the application more maintainable and scalable. Moin (14/02/2025)
  include FriendlySluggable

  has_one :m_category_gift_info, dependent: :destroy
  has_one_attached :banner_image
  has_many :m_classes

  # Delegations provides a delegate class method to easily expose contained objects’ public methods as your own.
  # Simply say, through delegation you can use public methods in other model directly. Moin (13/02/2025)
  delegate :present_contents, to: :m_category_gift_info, prefix: true, allow_nil: true

  # Validations
  validates :category_code, presence: true, uniqueness: true, length: { maximum: 6 }
  validates :category_name, presence: true, uniqueness: true, length: { maximum: 100 }
  validates :subtitle, presence: true, length: { maximum: 200 }
  validates :priority, presence: true, numericality: { greater_than: 0 }
  validate :banner_image_format

  accepts_nested_attributes_for :m_category_gift_info

  # Define the source attribute for friendly_id
  def slug_source
    :category_name
  end

  private

  # Validate banner image format
  def banner_image_format
    return unless banner_image.attached?
    return if banner_image.filename.extension.in?(%w[png])

    errors.add(:banner_image, I18n.t('activerecord.errors.models.m_category.attributes.banner_image.banner_image_extension'))
  end
end
