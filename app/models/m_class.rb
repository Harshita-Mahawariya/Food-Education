# MClass Model
class MClass < ApplicationRecord
  # Including the FriendlySluggable concern to adhere to the DRY principle. This module encapsulates all the shared logic related to:
  # - FriendlyId configuration
  # - Slug generation and updates
  # - Custom slug normalization (supporting Japanese characters)
  # - Callbacks to handle slug regeneration when the associated name changes
  # By including this concern, we ensure that these functionalities are reused across multiple models
  # without repeating the same code, making the application more maintainable and scalable. (Moin 14/02/2025)
  include FriendlySluggable

  belongs_to :m_class_type
  belongs_to :m_category
  has_many :m_class_settings, dependent: :destroy
  has_many :question_master_m_classes, dependent: :destroy
  has_many :question_masters, through: :question_master_m_classes

  # Delegations provides a delegate class method to easily expose contained objects’ public methods as your own.
  # Simply say, through delegation you can use public methods in other model directly. Moin (13/02/2025)
  delegate :type_name, to: :m_class_type, prefix: true, allow_nil: true
  delegate :category_name, to: :m_category, prefix: true, allow_nil: true

  has_many_attached :m_class_attachments do |attachable|
    attachable.variant :desktop, resize: '500x500', gravity: 'center', format: :webp
    attachable.variant :mobile, resize: '400x400', gravity: 'center', format: :webp
    attachable.variant :desktop_l, resize: '700x700', gravity: 'center', format: :webp
    attachable.variant :desktop_png, resize: '500x500', gravity: 'center', format: :png
  end

  accepts_nested_attributes_for :m_class_settings, allow_destroy: true

  # Validations
  validates :class_name, uniqueness: true
  validates :class_number, :class_name, :priority, :m_category_id, :time_required, :m_class_type_id, presence: true
  validates :class_content, length: { maximum: 500 }
  validates :person_in_charge, inclusion: { in: ['1 person', '2 persons', '3 persons'], message: '%<value>s is not a valid option' }
  validates :detail_information_url, format: URI::DEFAULT_PARSER.make_regexp(%w[http https]), allow_blank: true

  # Define the source attribute for friendly_id
  def slug_source
    :class_name
  end

  # Get formatted class details
  def class_details
    {
      class_name: class_name,
      category_name: m_category&.category_name,
      type_name: m_class_type&.type_name,
      duration: time_required
    }
  end
end
