# Calendar import for application
class Admins::FileImport::ShokuikuCalendarImport
  attr_accessor :row, :index, :file_headers, :errors, :main_col

  # @row: The current row being processed
  # @index: The index of the current row
  # @file_headers: An array of column headers from the Excel File file
  # @errors: An array to store any errors encountered while processing the ro
  # @main_col: The name of the main column used for data validation in the row.
  def initialize(row, index, file_headers, main_col)
    @row = row
    @index = index
    @file_headers = file_headers
    @errors = []
    @main_col = main_col
  end

  # This is a method that validates a single row of data from a Excel File file by calling validation methods for each column in the row.
  # The method returns nil if there are no errors, indicating that the row is valid.
  def validate_row
    file_headers.each do |file_header|
      # For each column header in the Excel File file, call the validation methods
      # to validate the data in that column.
      call_validations(file_header)
    end

    # If there are any errors encountered while processing the row,
    # return an array with the row index, the value in the main column, and the error messages.
    [index, row[main_col], errors.uniq] if errors.present?
  end

  # This is a method that calls validation methods for a single column in a Excel File file.
  # The method does not return anything. Instead, it calls various validation methods depending on the attributes of the current file header.
  def call_validations(file_header)
    # Get the display column name for the current file header.
    display_column_name = file_header.display_column_name

    # Call the validation methods for current file header.
    # If the "allow_empty" attribute is false, call the "validate_empty_data" method.
    validate_empty_data(display_column_name) unless file_header.allow_empty

    # If the "max_length" attibute is greater than zero, call the "validate_length" method.
    validate_length(display_column_name, file_header.max_length) if file_header.max_length&.positive?
    # If the "column_model_name" attribute is present and the "is_reference" attribute is true,
    # call the "validate_reference_data" method.
    validate_reference_data(display_column_name, file_header.reference_column, file_header.column_model_name) if file_header.column_model_name.present? && file_header.is_reference
    # Call the "validate_data_type" on each column.
    validate_data_type(display_column_name, file_header.data_type)
    # If the "validate_col_value" attribute is present, call the "validate_col_value" method.
    validate_column_value(display_column_name, file_header.validate_col_value, file_header.allow_empty) if file_header.validate_col_value.present?
  end

  def validate_empty_data(column_name)
    errors.push(I18n.t('file_uploads.empty_error', column_name: column_name)) if row[column_name].blank?
  end

  def validate_length(column_name, max_length)
    # If the length of the value in the current column is greater than the "max_length" attribute for the column,
    # add an error message to the "errors" array.
    errors.push(I18n.t('file_uploads.length_error', column_name: column_name, max_length: max_length)) if row[column_name].to_s.length > max_length
  end

  # Validate reference table
  def validate_reference_data(column_name, find_col, model_name, value_assign = false)
    reference_entry = model_name.singularize.classify.constantize.find_by("#{find_col}": row[column_name])
    if value_assign
      reference_entry.id if reference_entry.present?
    elsif row[column_name].present? && reference_entry.nil?
      errors.push(I18n.t('file_uploads.reference_not_found'))
    end
  end

  # Refactored data_type validation according to Rubocop standards
  def validate_data_type(column_name, data_type)
    return unless row[column_name].present?

    case data_type
    when 'boolean'
      validate_boolean(column_name)
    when 'date'
      validate_date_format(column_name)
    when 'string'
      false
    when 'integer'
      validate_integer(column_name)
    else
      validate_dynamic_type(column_name, data_type)
    end
  end

  def validate_boolean(column_name)
    value = row[column_name]
    return if ['〇', '✕'].include?(value)

    add_data_type_error(column_name, 'Boolean')
  end

  def validate_date_format(column_name)
    value = row[column_name]
    return if parse_date(value)

    add_data_type_error(column_name, 'Date')
  end

  def validate_integer(column_name)
    value = row[column_name].to_s
    if value.match?(/\./)
      add_data_type_error(column_name, 'Integer')
    else
      begin
        Integer(value)
      rescue ArgumentError
        add_data_type_error(column_name, 'Integer')
      end
    end
  end

  def validate_dynamic_type(column_name, data_type)
    value = row[column_name]
    return if value.is_a?(data_type.constantize)

    add_data_type_error(column_name, data_type)
  end

  def add_data_type_error(column_name, data_type)
    errors.push(I18n.t('file_uploads.data_type_error', data_type: data_type, column_name: column_name))
  end

  def parse_date(value)
    Date.strptime(value, '%Y/%m/%d')
    true
  rescue StandardError
    false
  end

  # Validate value
  def validate_column_value(column_name, col_value_array, allow_empty)
    return if allow_empty && row[column_name].to_s == ''

    errors.push(I18n.t('file_uploads.invalid_value', column_name: column_name, values: col_value_array.join(', '))) unless col_value_array.include?(row[column_name].to_s)
  end

  # Assign value to column
  def assign_value_to_column
    # Return key value array
    file_headers.to_h do |header|
      if header.is_reference
        [header.db_column_name, validate_reference_data(header.display_column_name, header.reference_column, header.column_model_name, true)]
      else
        [header.db_column_name, row[header.display_column_name]]
      end
    end
  end
end
