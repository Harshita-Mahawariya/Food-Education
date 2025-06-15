# MCalendars Helper
module Admins::MCalendarsHelper
  # Determines the row class based on the date
  def row_class(date)
    date.saturday? || date.sunday? ? 'color-red' : 'color-inherit'
  end

  # Fetches or initializes user calendar data with default values
  def user_calendar_data(user_data, user_id, date)
    data = user_data&.dig(user_id) || {}
    %i[is_am is_pm].index_with { |key| data.fetch(key, default_value(date)) }
  end

  # Generates a select tag for schedule data
  def schedule_select_tag(date, user_id, field, selected_value)
    select_tag schedule_field(date, user_id, field),
               options_for_select([['O', true], ['X', false]], selected_value)
  end

  # Generates a hidden field name for schedule data
  def schedule_field(date, user_id, field)
    "schedule[#{date}][#{user_id}][#{field}]"
  end

  # Default value (AM/PM) based on the date
  def default_value(date)
    !date.saturday? && !date.sunday?
  end

  def result_check(e_cnt, s_cnt, u_cnt)
    return ['error', I18n.t('admins.m_calendars.failed')] if failed(s_cnt, u_cnt)
    return ['notice', I18n.t('admins.m_calendars.partial_success')] if partial_success(e_cnt, s_cnt, u_cnt)

    ['notice', I18n.t('admins.m_calendars.success')] if success(e_cnt, s_cnt, u_cnt)
  end

  def failed(s_cnt, u_cnt)
    s_cnt.count.zero? && u_cnt.count.zero?
  end

  def partial_success(e_cnt, s_cnt, u_cnt)
    e_cnt.count.positive? && (s_cnt.count.positive? || u_cnt.count.positive?)
  end

  def success(e_cnt, s_cnt, u_cnt)
    e_cnt.count.zero? && (s_cnt.count.positive? || u_cnt.count.positive?)
  end

  def result_count(success_records, updated_records, errors)
    s_cnt = success_records.count
    e_cnt = errors.count
    u_cnt = updated_records.count
    t_cnt = s_cnt + e_cnt + u_cnt
    "<i>合計:</i> <b>#{t_cnt}</b>
     <i>追加:</i> <b>#{s_cnt}</b>
     <i>変更:</i> <b>#{u_cnt}</b>
     <i>失敗:</i> <b>#{e_cnt}</b>".html_safe
  end

  def formatted_month(date_string)
    Date.strptime(date_string, '%Y/%m/%d').strftime('%Y/%m')
  rescue ArgumentError
    nil # Return nil if date_string is not proper
  end

  def marked?(value)
    value == '〇'
  end

  # Method to provide date month and year format. - Harshita (11/02/2025)
  def format_date_with_day_kanji(date)
    "#{date.strftime('%m月%d日')} (#{get_day_kanji(date.wday)})"
  end

  # Method to provide weekday in local language - Harshita (11/02/2025)
  def get_day_kanji(day)
    week_days = %w[日 月 火 水 木 金 土]
    week_days[day]
  end

  # Method to get user local language from which the date format will be decided - Harshita (11/02/2025)
  def language_selection
    I18n.locale
  end

  # Method to provide date and day in english - Harshita (11/02/2025)
  def formatted_date(date)
    date.strftime('%m/%d (%A)')
  end

  # New method to determine which date format to use based on language selection - Harshita (11/02/2025)
  def localized_date_format(date)
    if language_selection == :ja
      format_date_with_day_kanji(date)
    else
      formatted_date(date)
    end
  end

  # format date
  def format_date(date_time)
    date_time.strftime('%Y/%m/%d') if date_time.present?
  end

  # Formats a given DateTime object into "YYYY/MM" format.
  def format_month(date_time)
    date_time.strftime('%Y/%m') if date_time.present?
  end
end
