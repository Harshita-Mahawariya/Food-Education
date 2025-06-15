# MCalendarsController
class Admins::MCalendarsController < Admins::BaseController
  require 'csv'
  include ApplicationHelper
  include Admins::MCalendarsHelper
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page')
  add_breadcrumb I18n.t('admins.m_calendars.index_title'), :admins_m_calendars_path, title: I18n.t('admins.m_calendars.index_title')

  before_action :set_month, only: %i[index new edit bulk_export]
  before_action :set_date_range, only: %i[index new edit bulk_export]
  before_action :set_m_calendars, only: %i[index edit bulk_export]
  before_action :set_calendar_data, only: %i[index edit bulk_export]
  before_action :set_m_users, only: %i[index new edit bulk_export]

  def index
    @m_calendar = @m_calendars.first if @m_calendars.present?
  end

  def new
    add_breadcrumb I18n.t('admins.m_calendars.create')
    @m_calendar = MCalendar.new
  end

  def create
    service = Admins::MCalendarService.new(calendar_params)
    messages = service.calendar_create

    if messages.empty?
      flash[:notice] = t('admins.m_calendars.success')
      redirect_to admins_m_calendars_path(month: calendar_params[0][:set_month])
    else
      flash.now[:alert] = messages.joins(', ')
      render :new, status: :ok
    end
  end

  def edit
    add_breadcrumb I18n.t('admins.m_calendars.edit')
    @m_calendar = MCalendar.find(params[:id])
    return unless @m_calendars.blank?

    flash[:alert] = t('admins.m_calendars.create_data')
    redirect_to new_admins_m_calendar_path(month: @set_month)
  end

  def update
    service = Admins::MCalendarService.new(calendar_params)
    messages = service.calendar_update

    if messages.empty?
      flash[:success] = t('admins.m_calendars.update_success')
      redirect_to admins_m_calendars_path(month: calendar_params[0][:set_month])
    else
      flash[:alert] = messages.joins(', ')
      render :edit, status: :ok
    end
  end

  def import
    add_breadcrumb t('import')
    return unless request.post?

    @errors = []
    @success_records = []
    @updated_records = []
    @total_records = 0

    history = HstFileUploadInfo.save_hst_file_info(params[:m_calendars][:excel_file], current_user_admin, 'm_calendars', 'import_m_calendars')

    validate_and_upload_excel_file
    result = result_check(@errors, @success_records, @updated_records)
    @upload_results = {
      filename: params[:m_calendars][:excel_file].try(:original_filename),
      uploaded_by: current_user_admin.fullname,
      upload_time: Time.zone.now,
      result_status: (result[1] if result.present?)
    }
    err_cnt = @errors.count.positive? ? 2 : 1
    history.update(success_count: @success_records.count, failure_count: @errors.count, updated_count: @updated_records.count)
    history.update(total_records: @success_records.count + @errors.count + @updated_records.count, is_success: result[0] == 'error' ? 0 : err_cnt, error_response: @errors)
  end

  def download_sample_file
    send_data MCalendar.generate_sample_excel_file('ShokuikuCalendar'), filename: '食育ユーザーカレンダ_サンプルファイル.xlsx', type: 'text/xlsx; charset=shift_jis'
  end

  def bulk_export
    return true if request.get? || request.head?

    send_data MCalendar.generate_excel_file(@m_calendars, 'ShokuikuCalendar'), filename: "#{@set_month}_食育ユーザーカレンダー_#{Date.today}_#{Time.now.to_i}.xlsx", type: 'text/xlsx; charset=shift_jis'
  end

  private

  def validate_and_upload_excel_file
    file = params[:m_calendars][:excel_file]
    file_headers = ImportFileColumn.where(file_type: 'ShokuikuCalendar').order(:display_order)

    flash[:errors] = I18n.t('file_uploads.invalid_file') unless file_headers.present?
    return false if Admins::FileImport::ValidateExcel.new(file, file_headers.count, flash, 2).validate_file

    headers = []
    header_result = []

    begin
      @excel = Roo::Excelx.new(file.path, encoding: Encoding::SJIS)
      @headers = @excel.row(1)
      @excel.each_with_index do |row, index|
        if index.zero?
          headers = row
          header_result = headers - file_headers.order(:display_order).pluck(:display_column_name)

          # Error if columns not match
          if header_result.present?
            flash[:error] = I18n.t('file_uploads.invalid_headers')
            break
          end
          next
        end
        next if [1].include?(index)

        key_hash = [@headers, row].transpose.to_h
        import_data(key_hash, index, file_headers)
      end
      unless header_result.present?
        result_type, message = result_check(@errors, @success_records, @updated_records)
        flash[:"#{result_type}"] = message
      end
    rescue StandardError
      flash[:error] = I18n.t('admins.m_calendars.invalid_file')
    end
  end

  def import_data(key_hash, index, file_headers)
    # Find errors in row
    calendar_import = Admins::FileImport::ShokuikuCalendarImport.new(key_hash, index, file_headers, 'メール')
    row_errors = calendar_import.validate_row

    valid_user_error = []
    email = key_hash['メール']
    if email.present?
      checker = Admins::RoleChecker.new(email)
      valid_user_error << I18n.t('file_uploads.invalid_user', email: email) unless checker.access_to_upload_calendar?
    end

    if row_errors.present? && valid_user_error.present?
      new_arr = (row_errors + valid_user_error).uniq
      row_errors = [row_errors[0], row_errors[1], new_arr]
    elsif valid_user_error.present?
      row_errors = [index, key_hash['メール'], valid_user_error]
    end
    @errors << row_errors if row_errors.present?

    # If there are errors, stop processing this row
    return if row_errors.present?

    # Assign values to the attributes of the m_calendar record
    m_calendar_data = calendar_import.assign_value_to_column.transform_keys(&:to_sym)

    # To-do : Need to confirm the data type of date column ( In excel )
    m_calendar_data[:set_date] = format_date(m_calendar_data[:set_date]) unless m_calendar_data[:set_date].is_a?(String)

    # Merge additional column values too.
    m_calendar_data.merge!(
      created_by: current_user_admin.id,
      set_month: formatted_month(m_calendar_data[:set_date])
    )

    begin
      update_result = update_calendar(key_hash, m_calendar_data)
      unless update_result
        m_calendar_data[:is_am] = marked?(m_calendar_data[:is_am])
        m_calendar_data[:is_pm] = marked?(m_calendar_data[:is_pm])
        create_calendar(key_hash, m_calendar_data) unless update_result
      end
    rescue StandardError => e
      @errors << [index, key_hash['メール'], ["データ挿入エラー#{e.message}"]]
    end
  end

  def update_calendar(_key_hash, calendar_data)
    # Find the existing calendar object into the calendar_data hash
    existing_calendar = MCalendar.find_by(user_admin_id: calendar_data[:user_admin_id], set_date: calendar_data[:set_date])

    if existing_calendar.present?
      # Merge updated_by attributed into the calendar_data hash
      calendar_data.merge!({ updated_by: current_user_admin.id })

      # update the existing record with the new data
      existing_calendar.update(
        is_am: marked?(calendar_data[:is_am]),
        is_pm: marked?(calendar_data[:is_pm])
      )
      @updated_records.push(I18n.t('file_uploads.update_msg'))
      true
    else
      # return false if no existing record was found.
      false
    end
  end

  def create_calendar(_key_hash, calendar_data)
    # Create new calendar object.
    MCalendar.create!(calendar_data)
    @success_records.push(I18n.t('file_uploads.insert_msg'))
  end

  def set_month
    @set_month = params[:month] || format_month(Time.zone.now.to_date)
  end

  def set_date_range
    start_date = Time.zone.parse("#{@set_month}/01").beginning_of_month
    end_date = start_date.end_of_month
    @date_range = start_date.to_date..end_date.to_date
  end

  def set_m_calendars
    @m_calendars = MCalendar.where(set_date: @date_range.to_a.map { |a| format_date(a.to_date) })
  end

  def set_calendar_data
    @calendar_data = @m_calendars.group_by(&:set_date).transform_values do |calendars|
      calendars.index_by(&:user_admin_id).transform_values { |c| { is_am: c.is_am, is_pm: c.is_pm } }
    end
  end

  def set_m_users
    @m_users = UserAdmin.select { |u| u.m_calendars.present? }
  end

  def calendar_params
    schedule_params = params[:schedule]
    formatted_schedule = []
    schedule_params.each_value do |users| # Using each_value as we don't need the key
      users.each_value do |user_data| # Using each_value here as well
        formatted_schedule << {
          user_id: user_data[:user_id],
          set_month: user_data[:date].to_date.strftime('%Y/%m'),
          set_date: user_data[:date].to_date.strftime('%d/%m/%Y'),
          is_am: user_data[:is_am],
          is_pm: user_data[:is_pm]
        }
      end
    end
    formatted_schedule
  end
end
