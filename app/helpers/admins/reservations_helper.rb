# Reservation helper for reservation edit
module Admins::ReservationsHelper
  MERIDIAN = %w[AM PM].freeze

  def meridian_collection
    MERIDIAN
  end

  def form_group(form, field, label_text, value, label_class: 'required fw-semibold fs-6 mb-2')
    content_tag(:div, class: 'form-group row p-3 align-items-center') do
      concat(content_tag(:div, form.label(field, label_text, class: label_class), class: 'col-md-3'))
      concat(content_tag(:div, form.text_field(field, class: 'form-control', value: value), class: 'col-md-9'))
    end
  end

  def reservation_detail(label, value)
    content_tag(:div, class: 'form-group row p-3 fs-6') do
      concat(content_tag(:div, label, class: 'col-md-3 text-muted'))
      concat(content_tag(:div, value, class: 'col-md-9'))
    end
  end

  def localized_date_format(date)
    format_date_with_day_kanji(date)
  end

  def formatted_slot_time(setting)
    return '' unless setting.start_time.present? && setting.end_time.present?

    "#{setting.start_time.strftime('%H-%M')} ~ #{setting.end_time.strftime('%H-%M')}"
  end

  def slot_booked?(setting, slot)
    return false unless slot.start_time.present? && slot.end_time.present?

    formatted_slot_time(setting) == "#{slot.start_time.strftime('%H-%M')} ~ #{slot.end_time.strftime('%H-%M')}"
  end

  def slot_checked_attribute(setting, slot)
    slot_booked?(setting, slot) ? 'checked' : ''
  end

  def slots(_meridian, _available_am_slots, _available_pm_slots) # rubocop:disable Lint/UnderscorePrefixedVariableName
    _meridian == 'AM' ? _available_am_slots : _available_pm_slots
  end

  def slot_booked_by_others?(booking_request_id, start_time, end_time)
    SlotBooking.exists?(booking_request_id: booking_request_id, start_time: start_time, end_time: end_time)
  end

  def format_date_with_day_kanji(date)
    month = date.strftime('%-m') # Removes leading zero from month
    day = date.strftime('%-d')   # Removes leading zero from day
    day_kanji = I18n.t('day_of_month')

    "#{month}月#{day}#{day_kanji}"
  end

  def format_date_with_full_year_and_day_kanji(date)
    year = date.strftime('%Y')  # Full year (2025)
    month = date.strftime('%m') # Zero-padded month (12)
    day = date.strftime('%d')   # Zero-padded day (17)
    day_kanji = get_day_kanji(date.wday) # Get kanji for the day

    "#{year}/#{month}/#{day}(#{day_kanji})"
  end

  def get_day_kanji(day)
    week_days = %w[日 月 火 水 木 金 土]
    week_days[day]
  end

  def localized_week_days
    start_date = Date.today.beginning_of_week(:sunday)
    weekdays = I18n.t('weekdays') # Fetch directly inside the method
    (0..6).map { |i| weekdays[(start_date + i.days).wday] }
  end

  def formatted_date(date)
    date&.strftime('%m/%d (%A)')
  end

  def language_selection
    I18n.locale
  end

  def reservation_class_detail(label1, value1, label2, value2)
    content_tag(:div, class: 'form-group row p-3 fs-6') do
      concat(content_tag(:div, label1, class: 'col-md-3 text-muted'))
      concat(content_tag(:div, value1, class: 'col-md-3'))
      concat(content_tag(:div, label2, class: 'col-md-3 text-muted'))
      concat(content_tag(:div, value2, class: 'col-md-3'))
    end
  end

  def class_count_setting
    ShokuikuCommonSetting.find_by(key: 'classes_count')
  end

  # Method to check if the slot is not approved and the booking request is accepting [Moin 18/03/2025]
  def show_approval_button?(slot, main_reservation)
    slot.slot_booking_status == 'not_approved' && main_reservation.booking_request_status == 'accepting'
  end

  # Helper method to get user names for a slot  [Moin 19/03/2025]
  def user_names_for_slot(slot)
    UserAdmin.where(id: slot.user_admin_slot_bookings.pluck(:user_admin_id)).pluck(:lastname, :firstname).map { |lastname, firstname| "#{lastname} #{firstname}" }.join(', ')
  end
end
