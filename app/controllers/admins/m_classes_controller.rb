# MClassesController
# This controller manages CRUD operations for MClasses in the Admins namespace.
# It uses Admins::MClassService to keep business logic separate from the controller.
class Admins::MClassesController < Admins::BaseController
  # Includes reusable logic for setting created_by and updated_by fields.
  # It includes `UserAdminConcern` to track user_admin records using `set_admin` method.(Moin-11/02/2025)
  include UserAdminConcern
  before_action :set_m_class, only: %i[show edit update destroy delete_attachment]
  before_action :set_categories, only: %i[new create edit update]
  # Adds breadcrumb navigation for user experience.
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page')
  add_breadcrumb I18n.t('m_classes.list'), :admins_m_classes_path, title: I18n.t('m_classes.list')

  # Displays a list of all MClasses.
  def index
    service = Admins::MClassService.new(nil)
    @m_classes = service.class_index
    return unless @m_classes.empty?

    flash[:alert] = I18n.t('m_classes.content_not_found')
  end

  # Shows details of a specific MClass.
  def show
    unless @m_class
      flash[:alert] = I18n.t('m_classes.content_not_found')
      redirect_to admins_m_classes_path
    end
    add_breadcrumb I18n.t('m_classes.show_class'), new_admins_m_class_path
  end

  # Initializes a new MClass form.
  def new
    @m_class = MClass.new
    add_breadcrumb I18n.t('m_classes.new_class'), new_admins_m_class_path
  end

  # Creates a new MClass record.
  def create
    service = Admins::MClassService.new(m_class_params)
    @m_class = service.class_create
    set_admin(@m_class, current_user_admin)

    if @m_class.save
      # Create default MClassSettings (3 AM panels and 5 PM panels)
      service.default_class_setting(@m_class)

      flash[:success] = I18n.t('flash.created_successfully')
      redirect_to edit_admins_m_class_path(@m_class)
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Updates an existing MClass.
  def update
    @m_class.updated_by = current_user_admin.id
    if @m_class.update(m_class_params.merge(updated_by: current_user_admin.id))
      save_m_class_attachments
      flash[:success] = I18n.t('flash.updated_successfully')
      redirect_to admins_m_class_path(@m_class)
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Fetches an existing MClass for editing.
  def edit
    if @m_class.nil?
      redirect_to admins_m_classes_path, alert: t('m_classes.not_found')
    else
      add_breadcrumb @m_class.class_name, admins_m_class_path(@m_class)
      add_breadcrumb I18n.t('actions.edit'), edit_admins_m_class_path(@m_class)
    end
  end

  # Deletes an MClass record.
  def destroy
    @m_class.destroy
    flash[:success] = I18n.t('flash.deleted_successfully')
    redirect_to admins_m_classes_path
    head :no_content
  end

  # Sorts attachments based on user-defined order.
  def sort_attachments
    params[:position].split(',').map(&:to_i).each_with_index do |id, index|
      attachment = ActiveStorage::Attachment.find_by(id: id)
      next unless attachment

      blob_id = attachment.blob_id
      variant_records = ActiveStorage::VariantRecord.where(blob_id: blob_id).pluck(:id)

      ActiveStorage::Attachment.where(record_id: variant_records).update_all(priority: index + 1)
      attachment.update(priority: index + 1)
    end
    head :ok
  end

  # Deletes an attachment from an MClass.
  def delete_attachment
    MClass.transaction do
      attch = @m_class.m_class_attachments.find_by(blob_id: params[:attch_id])
      if attch&.update(deleted: true) # Use safe navigation here
        @m_class.reload
        not_deleted_attchs = @m_class.m_class_attachments.where(deleted: false).order(:priority)

        not_deleted_attchs.each_with_index do |attch, index|
          variant_records = ActiveStorage::VariantRecord.where(blob_id: attch.blob_id).pluck(:id)
          ActiveStorage::Attachment.where(record_id: variant_records).update_all(priority: index + 1)
          attch.update(priority: index + 1)
        end

        render json: { message: t('m_classes.delete_image_message'), image_deleted: true }
      else
        render json: { message: t('m_classes.not_delete_image_message'), image_deleted: false }
      end
    end
  end

  private

  # Saves class attachments while ensuring they are in allowed formats.
  def save_m_class_attachments
    return unless params.dig(:m_class, :m_class_attachments).present?

    max_priority = ActiveStorage::Attachment.where(record_id: @m_class.id, record_type: 'MClass', deleted: false).pluck(:priority).max || 0

    params[:m_class][:m_class_attachments].each do |file|
      # Skip if the file is empty
      next if file == ''

      next unless ['image/webp', 'image/jpeg', 'image/jpg', 'image/png', 'video/mkv', 'video/avi', 'video/webm'].include?(file.content_type)

      # update max priority
      max_priority += 1

      @m_class.m_class_attachments.attach(
        io: file,
        # Generate unique key for the file
        key: "m_class/#{@m_class.id}/#{ActiveStorage::Blob.generate_unique_secure_token}",
        filename: file.original_filename
      )

      last_uploaded_image = @m_class.m_class_attachments.last
      last_uploaded_image.update(priority: max_priority)
    end
  end

  # Calling the service for all initialization
  def set_m_class
    service = Admins::MClassService.new(params)
    @m_class, @m_class_attachments, @class_settings = service.class_show.values_at(:m_class, :m_class_attachments, :class_settings)
  end

  # Loads all categories for dropdown selection.
  def set_categories
    @categories = MCategory.all
  end

  # Strong parameters to ensure only permitted attributes are submitted
  def m_class_params
    params.require(:m_class).permit(
      :class_number, :class_name, :priority, :m_category_id, :time_required,
      :class_content, :detail_information_url, :status, :m_class_type_id,
      :created_by, :updated_by, :person_in_charge, :school_info_display, :advance_meeting, :youtube_url,
      :start_time, :end_time,
      m_class_attachments_attributes: %i[id media_attachments _destroy],
      m_class_settings_attributes: %i[id start_time end_time meridian_time panel _destroy]
    )
  end
end
