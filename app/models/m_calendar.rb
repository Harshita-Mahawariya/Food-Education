# MCalendar model
class MCalendar < ApplicationRecord
  # Connect to UserAdmin (which is part of Admin)
  belongs_to :user_admin, class_name: 'UserAdmin', foreign_key: 'user_admin_id', optional: true
  validates :set_date, :set_month, presence: true

  # Generate download excel file
  def self.generate_excel_file(m_calendars, file_type)
    workbook = Axlsx::Package.new
    collection = ImportFileColumn.where(file_type: file_type).order(:display_order)
    db_field_array = collection.pluck(:db_column_name)
    headers = file_headers(collection)
    required = required_values(collection)
    sample = sample_value(collection)

    workbook.workbook.add_worksheet(name: 'Sheet 1') do |sheet|
      # Add styles
      bordered_style, header_style = add_styles(sheet)

      # Apply styles to each cell
      sheet.add_row(headers, style: header_style)
      sheet.add_row(required, style: bordered_style)
      sheet.add_row(sample, style: bordered_style)

      sheet.rows.each do |row|
        row.cells[1].type = :text # Column B
      end

      # Add horizontal freezing from 4th line
      sheet.sheet_view.pane do |pane|
        pane.top_left_cell = 'A4' # Starting from 4th row
        pane.state = :frozen
        pane.y_split = 3 # Freeze rows 1, 2, 3
        pane.active_pane = :bottom_right
      end

      # Add cream colors to the 3rd line
      sheet.rows[0].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' })
      sheet.rows[1].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' })
      sheet.rows[2].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' }, alignment: { horizontal: :right })

      # Add m_calendars data
      m_calendars.each do |m_calendar|
        row_data = generate_row_data(m_calendar, db_field_array)
        sheet.add_row(row_data, style: bordered_style)
      end
    end

    workbook.to_stream.read
  end

  # Generate row data
  def self.generate_row_data(calendar, db_field_array)
    db_field_array.map do |i|
      value = calendar.send(i)
      if %w[user_admin_id].include?(i)
        calendar.user_admin.email
      elsif value.is_a?(Date)
        value.strftime('%Y/%m/%d')
      elsif value.is_a?(TrueClass) || value.is_a?(FalseClass) # returns true if the value is boolean. ( is_am , is_pm )
        value ? '〇' : '✕'
      else
        value
      end
    end
  end

  # Class methods
  def self.add_styles(sheet)
    bordered_style = sheet.styles.add_style(border: { style: :thin, color: '000000' })
    header_style = sheet.styles.add_style(b: true, border: { style: :thin, color: '000000' })
    [bordered_style, header_style]
  end

  # Generate sample excel file
  def self.generate_sample_excel_file(file_type)
    workbook = Axlsx::Package.new
    workbook.workbook.add_worksheet(name: 'Sheet 1') do |sheet|
      collection = ImportFileColumn.where(file_type: file_type).order(:display_order)
      headers = file_headers(collection)
      required = required_values(collection)
      sample = sample_value(collection)

      # Add styles
      bordered_style, header_style = add_styles(sheet)

      # Apply styles to each cell
      sheet.add_row(headers, style: header_style)
      sheet.add_row(required, style: bordered_style)
      sheet.add_row(sample, style: bordered_style)

      sheet.rows.each do |row|
        row.cells[1].type = :text # Column B
      end

      # Add horizontal freezing from 4th line
      sheet.sheet_view.pane do |pane|
        pane.top_left_cell = 'A4' # Starting from 4th row
        pane.state = :frozen
        pane.y_split = 3 # Freeze rows 1, 2, 3
        pane.active_pane = :bottom_right
      end

      # Add cream colors to the 3rd line
      sheet.rows[0].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' })
      sheet.rows[1].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' })
      sheet.rows[2].style = sheet.styles.add_style(bg_color: 'FFFFCC', border: { style: :thin, color: '000000' }, alignment: { horizontal: :right })
    end

    workbook.to_stream.read
  end

  # Excel File Headers
  def self.file_headers(collection)
    collection.pluck(:display_column_name)
  end

  def self.sample_value(collection)
    collection.pluck(:sample_value)
  end

  def self.required_values(collection)
    # To prevent SQL injection and properly handle dynamic values in SQL queries storing values in variable
    allow_empty_true = I18n.t('admins.m_calendars.allow_empty_true')
    allow_empty_false = I18n.t('admins.m_calendars.allow_empty_false')

    collection.select("CASE WHEN allow_empty THEN '#{allow_empty_true}' ELSE '#{allow_empty_false}' END AS value").map(&:value)
  end
end
