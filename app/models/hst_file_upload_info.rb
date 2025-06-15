# File upload history model
class HstFileUploadInfo < ApplicationRecord
  has_one_attached :attachment

  # Class method to save historical information about a file upload
  # Parameters:
  # - file: The uploaded file object
  # - current_admin: The current admin user performing the upload
  # - module_name: The name of the module where the file is being uploaded
  # - action_name: The action name within the module related to the file upload
  # Returns:
  # - An instance of the HstFileUploadInfo model with the attached file

  def self.save_hst_file_info(file, current_admin, module_name, action_name)
    # Create a new record in the HstFileUploadInfo model with metadata about the upload
    history = HstFileUploadInfo.create(
      upload_filename: file.try(:original_filename), # Safely fetch the original filename of the file
      uploaded_by: current_admin.fullname, # Record the name of the admin uploading the file
      module_name: module_name, # Record the module name associated with the upload
      action_name: action_name # Record the action name associated with the upload
    )

    # Attach the uploaded file to the newly created record using ActiveStorage
    history.attachment.attach(
      io: file, # The actual file object to be uploaded
      key: "hst_file_upload/#{history.id}/#{ActiveStorage::Blob.generate_unique_secure_token}", # A unique path for the file within ActiveStorage
      filename: file.try(:original_filename) # The original filename for reference
    )

    # Return the HstFileUploadInfo instance with its associated metadata and file attachment
    history
  end
end
