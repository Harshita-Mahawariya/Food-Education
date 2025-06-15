# MClasses Helper
module Admins::MClassesHelper
  # The `.freeze` method ensures the array is immutable, preventing accidental modification.
  MERIDIAN = %w[AM PM].freeze

  def meridian_collection
    MERIDIAN
  end

  # Generates a collection of fields for the m_class display.
  # If additional fields need to be shown for @m_class, add them here to keep the view clean and maintainable.
  def m_class_field_rows(m_class)
    [
      { label: t('m_classes.class_number'), value: m_class.class_number },
      { label: t('m_classes.class_name'), value: m_class.class_name },
      { label: t('m_classes.m_class_type'), value: m_class.m_class_type_type_name },
      { label: t('m_classes.time_required'), value: m_class.time_required },
      { label: t('m_classes.class_content'), value: m_class.class_content },
      { label: t('m_classes.priority'), value: m_class.priority },
      { label: t('m_classes.detail_information_url'), value: m_class.detail_information_url? ? link_to(m_class.detail_information_url, m_class.detail_information_url, target: '_blank', class: 'text-primary') : t('null_data') },
      { label: t('m_classes.person_in_charge'), value: m_class.person_in_charge },
      { label: t('m_classes.status'), value: m_class.status ? t('status.published') : t('status.unpublished') },
      { label: t('m_classes.advance_meeting'), value: m_class.advance_meeting ? t('status_yes') : t('status_no') },
      { label: t('m_classes.youtube_url'), value: m_class.youtube_url? ? link_to(m_class.youtube_url, m_class.youtube_url, target: '_blank', class: 'text-primary') : t('null_data') }
    ]
  end

  # Generates a collection of fields for the m_class_settings display.
  # If additional fields need to be shown for setting, add them here to keep the view clean and maintainable.
  def time_settings_collection(setting)
    start_time = setting&.start_time&.strftime('%H:%M')
    end_time = setting&.end_time&.strftime('%H:%M')
    panel_number = setting.panel.to_s.delete('Panel').strip
    [
      {
        label: t('m_classes.time_settings.panel', number: panel_number), value: "#{start_time} ~ #{end_time}"
      }
    ]
  end
end
