# MCalendar Service
class Admins::MCalendarService < BaseService
  def initialize(params)
    super() # Call the parent class's initialize
    @params = params
  end

  def calendar_index
    @calendars = MCalendar.includes(:m_users)
    @calendar
  end

  def calendar_create
    set_calendar
  end

  def calendar_update
    set_calendar
  end

  def calendar_csv_upload(file)
    imported_count = 0
    failed_rows = []
    users = []
    CSV.foreach(file.path, headers: true) do |row|
      data = row.to_hash
      users << data['user_admin_id']
      object = MCalendar.find_or_create_by(user_admin_id: data['user_admin_id'], set_date: data['set_date'])
      object.set_month = data['set_month']
      object.is_am = data['is_am']
      object.is_pm = data['is_pm']

      if object.save
        imported_count += 1
      else
        failed_rows << { row: row.to_s, errors: object.errors.full_messages }
      end
    end
    { imported_count: imported_count, failed_rows: failed_rows, managers: users.map { |user| MUser.find_by(id: user.to_i).name } }
  end

  private

  def set_calendar
    errors = []
    @params.each do |param|
      @calendar = MCalendar.find_or_create_by(user_admin_id: param[:user_id], set_date: param[:set_date])
      @calendar.is_am = param[:is_am]
      @calendar.is_pm = param[:is_pm]
      @calendar.set_month = param[:set_month]
      errors << { user_id: @calendar.user_admin_id, date: @calendar.set_date, errors: @calendar.errors.full_messages } unless @calendar.save
    end
    errors
  end
end
