# The categories helper for application
module Admins::MCategoriesHelper
  # Generates a collection of fields for the m_category display.
  # If additional fields need to be shown for @m_category, add them here to keep the view clean and maintainable.
  def m_category_field_rows(m_category)
    [
      { label: t('m_categories.category_code'), value: m_category.category_code },
      { label: t('m_categories.category_name'), value: m_category.category_name },
      { label: t('m_categories.subtitle'), value: m_category.subtitle },
      { label: t('m_categories.banner_image'), value: banner_image(m_category) },
      { label: t('m_categories.other_comments'), value: m_category.other_comments },
      { label: t('m_categories.priority'), value: m_category.priority },
      { label: t('m_categories.status'), value: m_category.status }
    ]
  end

  # Method for category gift info association nested form
  def m_category_gift_info_field_rows(m_category)
    [
      { label: t('m_category_gift_info.present_image'), value: present_image(m_category) },
      { label: t('m_category_gift_info.present_contents'), value: content_tag(:div, m_category&.m_category_gift_info_present_contents&.html_safe, class: 'responsive-content') }
    ]
  end

  # Method for other contents attribute
  def other_contents(m_category)
    [
      { label: t('m_categories.other_contents'), value: content_tag(:div, m_category&.other_contents&.html_safe, class: 'responsive-content') }
    ]
  end

  private

  # Method for fetching has one attached present image
  def present_image(m_category)
    gift_info = m_category&.m_category_gift_info
    present_image = gift_info&.present_image

    if present_image&.attached?
      link_to t('m_categories.image_link'), "#{ENV.fetch('LOCAL_HOST', nil)}#{Rails.application.routes.url_helpers.rails_blob_url(m_category.m_category_gift_info.present_image, only_path: true)}", target: '_blank'
    else
      t('m_categories.no_image')
    end
  end

  # Method for fetching has one attached banner image
  def banner_image(m_category)
    if m_category&.banner_image&.attached?
      link_to t('m_categories.image_link'), "#{ENV.fetch('LOCAL_HOST', nil)}#{Rails.application.routes.url_helpers.rails_blob_url(m_category.banner_image, only_path: true)}", target: '_blank'
    else
      t('m_categories.no_image')
    end
  end
end
