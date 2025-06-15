# Reservation Controller to handle search and data lists
class Admins::ReservationsController < Admins::BaseController
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page') # breadcrumb fixing as per project theme requirements
  before_action :fetch_booking_request, only: %i[update school_information_edit class_information_edit booking_request_edit calendar_slot_edit user_selection_edit] # Using before action to fetch the booking request request in multiple methods (Harshita - 25-02-2025)
  before_action :fetch_booking_request_by_slug, only: %i[edit update show] # Method to implement slug in url (Harshita - 27-02-2025)

  def index
    @categories = MCategory.all
    @reservations = BookingRequest.includes(:school_information, :store_information, :school_class_info, { slot_bookings: :user_admin_slot_bookings }, { m_class: %i[m_category m_class_type] }, :feedback).order(id: :asc)
    add_breadcrumb I18n.t('admins.reservations.index')
  end

  def search_filter
    service = Admins::ReservationService.new(params, nil) # call service to fetch booking data
    reservations = service.search_booking_details # applied search here (Harshita - 18-02-2025)
    sorted_ids = reservations&.pluck(:id)
    # Using this sql query to maintatin the sorted order of ids so that we can show the correct ordered data when user is sorting the booking request on rearrangement dates after discussion with seniors (Harshita - 27-03-2025)
    case_sql = sorted_ids.map.with_index { |id, index| ActiveRecord::Base.sanitize_sql_array(['WHEN ? THEN ?', id, index]) }.join(' ')
    @reservations = BookingRequest.where(id: sorted_ids).includes(:feedback, :school_information, { slot_bookings: :user_admin_slot_bookings }, :store_information, :school_class_info, m_class: %i[m_category m_class_type]).order(Arel.sql("CASE id #{case_sql} END"))
    # Converting the array into active relation object using where condition (Harshita - 27-02-2025)
    respond_to do |format|
      format.turbo_stream # calling the reservation_list partial from here with searched data (Harshita - 19-02-2025)
      format.html { head :no_content }
    end
  end

  def edit
    calendar_view_details # Calling method to fetch details required in calendar view (Harshita 10-03-2025)
    # Move breadcrumbs outside the loop
    add_breadcrumb I18n.t('admins.reservations.index'), admins_reservations_path
    add_breadcrumb I18n.t('admins.reservations.edit')
  end

  def prev_month
    current_date = params[:month].present? ? Date.strptime(params[:month], '%Y-%m') : Date.today
    redirect_to edit_admins_reservation_path(@booking_requests, month: current_date.prev_month.strftime('%Y-%m'))
  end

  def next_month
    current_date = params[:month].present? ? Date.strptime(params[:month], '%Y-%m') : Date.today
    redirect_to edit_admins_reservation_path(@booking_requests, month: current_date.next_month.strftime('%Y-%m'))
  end

  def update
    # Date is getting updated into small manageable partials (Harshita - 25-02-2025)
  end

  # Method to update school info details in edit reservation (Harshita - 27-02-2025)
  def school_information_edit
    booking_request = @booking_request # Assigning it to local variable to update the associated data as better practice (Harshita - 25-02-2025)
    booking_request.school_information.update(school_name: params[:school_name], post_code: params[:postal_code], address: params[:address], telephone_number: params[:school_phone_number]) # Update booking request has one school information details (Harshita - 25-02-2025)
    update_response(booking_request)
  end

  # Method to update class info details in edit reservation (Harshita - 27-02-2025)
  def class_information_edit
    booking_request = @booking_request # Assigning it to local variable to update the associated data as better practice (Harshita - 25-02-2025)
    booking_request.school_class_info.update(classes_count: params[:total_classes], students_count: params[:total_people]) # Update booking request has one school class info details (Harshita - 25-02-2025)
    update_response(booking_request)
  end

  # Method to save booking request details (Harshita - 27-02-2025)
  def booking_request_edit
    booking_request = @booking_request # Assigning it to local variable to update the data as better practice (Harshita - 25-02-2025)
    # Update booking request details (Harshita - 25-02-2025)
    booking_request.update(memo: params[:memo]) if params[:meeting_url].nil? && params[:support].nil? # Update Memo value when params memo present (Harshita - 27-02-2025)
    booking_request.update(meeting_url: params[:meeting_url]) if params[:memo].nil? && params[:support].nil? # Update Memo value when params meeting_url present (Harshita - 27-02-2025)
    booking_request.update(support: params[:support]) if params[:meeting_url].nil? && params[:memo].nil? # Update Memo value when params support present (Harshita - 27-02-2025)
    update_response(booking_request)
  end

  # Method to Fetch booking request details in edit reservation (Harshita - 27-02-2025)
  def fetch_booking_request
    @booking_request = BookingRequest.find(params[:id]) # Method to fetch booking request data (Harshita - 25-02-2025)
  end

  def fetch_booking_request_by_slug
    @booking_request = BookingRequest.friendly.find(params[:id]) # Method to fetch the booking request by slug in show and edit (Harshita - 11-03-2025)
  end

  # Method to save calendar related information (Harshita - 25-02-2025)
  def calendar_slot_edit
    booking_request = @booking_request # Assigning it to local variable to update the data as better practice (Harshita - 25-02-2025)
    slot = SlotBooking.find_by(id: params[:slot_id]) # Fetch slot to update (Harshita - 25-02-2025)
    return unless slot # Ensure slot exists (Moin 17-03-2025)

    # Convert the input number of classes to an integer (Moin 17-03-2025)
    new_classes_count = params[:number_of_classes].to_i

    # Validate if the updated number of classes exceeds the allowed limit for this booking request (Moin 17-03-2025)
    if exceeds_class_limit?(booking_request, slot, new_classes_count)
      flash[:alert] = I18n.t('flash.slot_booking.class_limit_exceeded', max_classes: max_allowed_classes(booking_request))
      redirect_back(fallback_location: edit_admins_reservation_path(booking_request)) and return
    end

    if params[:am_slot].present? || params[:pm_slot].present?
      selected_time = if params[:am_slot].present?
                        slot.booking_request.m_class.m_class_settings.find_by(id: params[:am_slot].first.to_i)
                      else
                        slot.booking_request.m_class.m_class_settings.find_by(id: params[:pm_slot].first.to_i)
                      end
      selected_slot_time = "#{selected_time.start_time.strftime('%H-%M')} ~ #{selected_time.end_time.strftime('%H-%M')}" # Fetch selected_slot_time to update (Moin - 11-02-2025)
      # Update particular slot with params (Harshita - 25-02-2025)
      slot.update(grade: params[:grade], klass: params[:class], students_count: params[:total_nu_of_participating_students], number_of_classes: params[:number_of_classes], start_time: selected_time.start_time, end_time: selected_time.end_time, slot_time: selected_slot_time)
    else
      slot.update(grade: params[:grade], klass: params[:class], students_count: params[:total_nu_of_participating_students], number_of_classes: params[:number_of_classes])
    end
    update_response(booking_request) # Call method for redirection and flash message from method (Harshita - 25-02-2025)
  end

  def show
    calendar_view_details # Calling method to fetch details required in calendar view (Harshita 10-03-2025)
    # Move breadcrumbs outside the loop
    add_breadcrumb I18n.t('admins.reservations.index'), admins_reservations_path
    add_breadcrumb I18n.t('admins.reservations.show')
  end

  # Method to update memo and support from notes display modal pop up (Harshita - 04-03-2025)
  def booking_memo_support_edit
    booking_request = BookingRequest.find_by(id: params[:booking_id]) # Fecth the booking request from unique booking id (Harshita - 04-03-2025)
    booking_request.update(memo: params[:memo], support: params[:support]) # Update booking request with params (Harshita - 04-03-2025)
    redirect_to_index # Redirect to index (Harshita - 04-03-2025)
  end

  def approve_slot
    booking_data = BookingRequest.find_by(booking_id: params[:application_id])
    # Update sot booking status to "waiting for prior meeting" and booking request status to "in-progress" (Harshita - 04-03-2025)
    slots = booking_data.slot_bookings
    if params[:priority].to_i == 1
      slots.where(priority: 1).update(slot_booking_status: 2)
      priority = 2
    else
      slots.where(priority: 2).update(slot_booking_status: 2)
      priority = 1
    end
    unapproved_slots = slots.where(priority: priority)
    # Delete User admin slot bookings first to maintain db (Harshita - 04-03-2025)
    UserAdminSlotBooking.where(slot_booking_id: unapproved_slots.pluck(:id)).delete_all
    unapproved_slots.delete_all
    booking_data.update(booking_request_status: 2)
    redirect_to_index
  end

  # Method to update user admin selection for a slot (Harshita - 06-03-2025)
  def user_selection_edit
    booking_request = @booking_request
    booking_request.update(support: params[:support]) # Update support with params data (Harshita - 06-03-2025)
    slot = SlotBooking.find_by(id: params[:slot_id]) # Find slot booking record (Harshita - 06-03-2025)
    slot.user_admin_slot_bookings.each { |track| UserAdminSlotBooking.find_by(id: track).delete } # Delete all user Admin slot booking records as we got the new values in params (Harshita - 06-03-2025)
    params[:user_selection].each { |admin| UserAdminSlotBooking.find_or_create_by(user_admin_id: admin, slot_booking_id: params[:slot_id]) } # Update user admin for slot booking with params data and using find_or_create_by to avoid duplicacy (Harshita - 06-03-2025)
    redirect_to_index
  end

  private

  # Method to show flash once data is updated and redirect to edit page with updated details (Harshita - 27-02-2025)
  def update_response(booking_request)
    @booking_request = booking_request
    flash[:success] = I18n.t('flash.updated_successfully')
    redirect_to edit_admins_reservation_path(@booking_request)
  end

  # Method to show flash and redirect to index from edit modals on submit (Harshita - 06-03-2025)
  def redirect_to_index
    flash[:success] = I18n.t('flash.updated_successfully')
    redirect_to admins_reservations_path
  end

  def calendar_view_details
    booking_request = @booking_request # Assigning it to local variable to find the associated data as better practice (Harshita - 25-02-2025)
    service = Admins::ReservationService.new(booking_request, nil) # call service to fetch booking data
    @booking_request_details = service.fetch_booking_request_details # Fetch all booking details associated data (Harshita - 10-03-2025)
    @booked_slots = SlotBooking.where(booking_request_id: @booking_request.id).pluck(:start_time, :end_time).to_set
    calendar_detail_service = Admins::ReservationService.new(params, booking_request) # call service to fetch calendrs data (Harshita - 11-03-2025)
    @data = calendar_detail_service.calendar_details_for_edit_show
  end

  # Method to check if the total number of classes for a booking request exceeds the allowed limit (Moin 17-03-2025)
  def exceeds_class_limit?(booking_request, slot_booking, new_classes_count)
    max_allowed_classes = booking_request.school_class_info&.classes_count.to_i
    existing_classes_sum = booking_request.slot_bookings.where.not(id: slot_booking.id).sum(:number_of_classes)

    (existing_classes_sum + new_classes_count) > max_allowed_classes
  end

  # Method to fetch the maximum allowed number of classes for a given booking request (Moin 17-03-2025)
  def max_allowed_classes(booking_request)
    booking_request.school_class_info&.classes_count.to_i
  end
end
