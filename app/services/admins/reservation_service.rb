# Reservation Service
class Admins::ReservationService < BaseService
  def initialize(params, booking_request)
    super() # Call the parent class's initialize
    @params = params
    @booking_request = booking_request
  end

  def search_booking_details
    details = search_on_school(@params[:school_name]) # Method will search the booking on school name (Harshita - 18-02-2025)
    details = search_on_class_associated_details(@params, details) # Method will search booking on basis of class associated data (Harshita - 18-02-2025)
    details = search_on_booking_request_status(@params, details) # Method to fetch the booking request on basis of status (Harshita - 21--3-2025)
    details = search_on_booking_request_preliminary_date(@params, details) # Method to fetch the booking request on basis of preliminary date (Harshita - 21--3-2025)
    details = search_on_booking_dates(@params[:reservation_from], @params[:reservation_to], details) # Method will search booking details within date range (Harshita - 18-02-2025)
    search_sort_on_rearrangements(@params[:rearrangement], details) # Method to sort the booking details (Harshita - 18-02-2025)
  end

  # Method to Fetch booking request details with associated data in edit reservation (Harshita - 27-02-2025)
  def fetch_booking_request_details
    booking_request = @params
    booking_request_details = [] # Fecthing the associated data and storing it in one variable for simplification of edit (Harshita - 25-02-2025)
    email = ShokuikuOtp.where(visitor_id: booking_request.visitor_id).last.email_address
    class_details = booking_request.m_class.class_details # Fetch MClass details using model logic (Harshita - 25-02-2025)
    school_class_info = booking_request.school_class_info.school_class_information # Fetch school class info details using model logic (Harshita - 25-02-2025)
    school_information = booking_request.school_information.school_details # Fetch school information details using model logic (Harshita - 25-02-2025)
    booking_request_details << { email: email }
    booking_request_details << class_details
    booking_request_details << school_class_info
    booking_request_details << school_information
    booking_request_details.flatten.reduce(:merge)
  end

  def calendar_details_for_edit_show
    params = @params
    year = params[:year].present? ? params[:year].to_i : Date.today.year
    # Fetch month from slot's booking date instead of today's date
    current_date = params[:month].present? ? Date.strptime(params[:month], '%Y-%m') : @booking_request.slot_bookings.first&.booking_date&.to_date || Date.today
    first_day_of_month = current_date.beginning_of_month
    last_day_of_month = current_date.end_of_month
    m_class = @booking_request.m_class # Fetch the selected class
    email = ShokuikuOtp.where(visitor_id: @booking_request.visitor_id).last&.email_address
    # Fetch the MClassTypes i,e Offline and Both(Online & offline) class type.
    offline_class_types = [I18n.t('m_class_types.offline'), I18n.t('m_class_types.both_online_offline')]
    offline_class_ids = MClassType.where(type_name: offline_class_types).pluck(:id)
    booked_offline_dates = SlotBooking.joins(:booking_request)
                                      .where(booking_requests: { m_class_id: MClass.where(m_class_type_id: offline_class_ids) })
                                      .pluck(:booking_date)
                                      .to_set(&:to_date)
    person_required = extract_person_count(m_class.person_in_charge)
    # Fetch AM/PM availability counts from MCalendar
    slot_counts = MCalendar.where(set_date: first_day_of_month..last_day_of_month).group_by(&:set_date).transform_values do |calendars|
      is_am_count = calendars.count(&:is_am)
      is_pm_count = calendars.count(&:is_pm)
      {
        date: calendars.first.set_date,
        is_am: [is_am_count, person_required].min == person_required ? is_am_count : 0,
        is_pm: [is_pm_count, person_required].min == person_required ? is_pm_count : 0
      }
    end
    available_dates = slot_counts.keys.uniq
    # Fetch available time slots for the selected class
    available_am_slots = m_class.m_class_settings.for_meridian('AM').ordered_by_panel
    available_pm_slots = m_class.m_class_settings.for_meridian('PM').ordered_by_panel
    {
      year: year,
      current_date: current_date,
      first_day_of_month: first_day_of_month,
      last_day_of_month: last_day_of_month,
      available_dates: available_dates,
      slot_counts: slot_counts,
      available_am_slots: available_am_slots,
      available_pm_slots: available_pm_slots,
      m_class: m_class,
      email: email,
      booked_offline_dates: booked_offline_dates
    }
  end

  private

  # Method to get range for date search to get precise data
  def date_range(reservation_from, reservation_to)
    # Cases for date ranges - when from and to are present or absent
    if reservation_from.present? && reservation_to.present?
      reservation_from..reservation_to
    elsif reservation_from.present?
      reservation_from..reservation_from
    elsif reservation_to.present?
      reservation_to..reservation_to
    end
  end

  def search_on_booking_dates(reservation_from, reservation_to, details)
    return details if details.blank?

    # reservation_from = DateTime.parse(reservation_from)
    date_ranges = date_range(reservation_from, reservation_to) # Calling dte range method to fetch date range
    return details if date_ranges.nil?

    details.select { |record| date_ranges.cover?(record.created_at.strftime('%Y-%m-%d')) } # Fetch records on basis of booking creation date as we are using same in reservation index (Harshita - 18-02-2025)
  end

  def search_on_class_associated_details(params, data)
    data = search_on_class_attribute(:m_category_id, params[:m_category_id], data) # Method to fetch details on m_category (Harshita - 18-02-2025)
    data = search_on_class_attribute(:m_class_type_id, params[:m_class_type_id], data) # Method to fetch details on m_class_type (Harshita - 18-02-2025)
    data = search_on_class_attribute(:m_class_id, params[:m_class_id], data) # Method to fetch details on m_class (Harshita - 18-02-2025)
    data = search_on_class_status(params[:class_status].compact_blank, data) # Method to fetch details on m_class_status (Harshita - 18-02-2025)
    search_on_class_person_incharge(params[:person_in_charge].compact_blank, data) # Method to fetch details on person in charge (Harshita - 18-02-2025)
  end

  def search_on_booking_request_status(params, data)
    return data if params[:reservation_status].compact_blank.blank?

    reservation_status_set = params[:reservation_status].map(&:to_s)
    data.select { |booking_request| reservation_status_set.include?(booking_request.booking_request_status.to_s) }
  end

  def search_on_booking_request_preliminary_date(params, details)
    return details if details.blank?

    reservation_from = params[:preliminary_meeting_date_from]
    reservation_to = params[:preliminary_meeting_date_to]
    date_ranges = date_range(reservation_from, reservation_to) # Calling the range method to fetch date range
    return details if date_ranges.nil?

    # Fetch booking rquest on basis of preliminary dates from booking request details (Harshita - 21-03-2025)
    slots = SlotBooking.select { |slot| date_ranges.cover?(slot.preliminary_date.strftime('%Y-%m-%d')) }.pluck(:booking_request_id)
    details.select { |detail| slots.include?(detail.id) } # Filter details array based on matching booking IDs (Harshita - 21-03-2025)
  end

  def search_on_class_person_incharge(person_in_charge, data)
    return data if data.blank? || person_in_charge.blank?

    person_in_charge_set = person_in_charge.map(&:to_s) # Select the records where m_class.person_in_charge matches any value in person_in_charge_set (Harshita - 18-02-2025)
    data.select { |booking_request| person_in_charge_set.include?(booking_request.person_in_charge.to_s) }
  end

  def search_on_class_status(class_status, data)
    return data if class_status.blank?

    class_status_set = class_status.map(&:to_s)
    data.select { |booking_request| class_status_set.include?(booking_request.status.to_s) }
  end

  def search_on_class_attribute(attribute, value, data)
    return data if data.blank? || value.blank?

    case attribute # Case will check the attribute and will retrive the data according to value (Harshita - 18-02-2025)
    when :m_class_id
      data.where(m_class_id: value.to_i)
    when :m_class_type_id
      data.joins(:m_class).where(m_classes: { m_class_type_id: value })
    when :m_category_id
      data.joins(:m_class).where(m_classes: { m_category_id: value.to_i })
    else
      data
    end
  end

  def search_on_school(school_name)
    return BookingRequest.all if school_name.blank?

    BookingRequest.joins(:school_information).where('school_informations.school_name ILIKE ?', "%#{school_name}%") # Fetch details on basis of associated school name (Harshita - 18-02-2025)
  end

  def extract_person_count(person_in_charge)
    return 0 if person_in_charge.blank?

    person_count = person_in_charge.to_i
    person_count.positive? ? person_count : 0
  end

  # Method to sort data on basis of rearrangement dates
  def search_sort_on_rearrangements(rearrangement, data)
    data = BookingRequest.where(id: data.map(&:id)).includes(:slot_bookings) # Avoids N+1
    if rearrangement == 'booking_date'
      data.sort_by { |booking_request| booking_request.slot_bookings.first&.booking_date || Date.new(9999, 12, 31) }
    elsif rearrangement == 'preliminary_meeting_date'
      data.sort_by { |booking_request| booking_request.slot_bookings.first&.preliminary_date || Date.new(9999, 12, 31) }
    else
      data
    end
  end
end
