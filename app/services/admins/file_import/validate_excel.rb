# ExcelImport
class Admins::FileImport::ValidateExcel
  attr_accessor :file, :colunm_length, :flash, :empty_length

  # @file: The uploaded Excel file
  # @colunm_length: The expected number of columns in the Excel file
  # @flash: A flash message object used to display error messages to the user
  # @empty_length: The expected minimum number of records in the Excel file. This is an optional parameter with a default value of 1.
  def initialize(file, colunm_length, flash, empty_length = 1)
    @file = file
    @colunm_length = colunm_length
    @flash = flash
    @empty_length = empty_length
  end

  # This is a method that calls three other methods to validate an uploaded Excel file.
  # This method returns true if any of the three validation methods returns true, indicating that the file is invalid.
  # Otherwise, it returns false, indicating that the file is valid.
  # Note that the `== true` comparison is not necessary and can be omitted, as the methods already return a boolean value.
  def validate_file
    excel_file? == true || empty_file? == true || colunm_count_mismatch? == true
  end

  private

  # This is a metthod that checks if a file is having a '.xlsx' extension
  def excel_file?
    return false if File.extname(file.original_filename) == '.xlsx'

    flash[:error] = I18n.t('file_uploads.invalid_file')
    # Return true to indicate that the file is invalid
    true
  end

  # # This method will check whether the file is empty except the first , second and third row which contains header and sample value
  def empty_file?
    tempfile = file.tempfile
    excel = Roo::Excelx.new(tempfile.path)
    # Get the number of rows in the Excel file (worksheet)
    @total_records = excel.last_row
    if @total_records.nil? || @total_records == empty_length
      flash[:error] = I18n.t('file_uploads.empty_file')
      return true
    end
    false
  end

  # This method checks if the uploaded Excel file has the expected number of columns or not.
  def colunm_count_mismatch?
    @excel = Roo::Excelx.new(file.path, encoding: Encoding::SJIS)
    @headers = @excel.row(2)
    return false unless @headers.length != colunm_length

    flash[:error] = I18n.t('file_uploads.invalid_headers')
    true
  end
end
