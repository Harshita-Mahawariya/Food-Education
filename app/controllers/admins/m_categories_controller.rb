# MCategoriesController
# This controller manages the CRUD operations for MCategory in the Admins namespace.
# It leverages Admins::MCategoryService for business logic to keep the controller clean.
class Admins::MCategoriesController < Admins::BaseController
  # Includes reusable logic for setting created_by and updated_by fields.
  # It includes `UserAdminConcern` to track user_admin records using `set_admin` method.(Moin-11/02/2025)
  include UserAdminConcern
  # Adds breadcrumb navigation for better user experience.
  add_breadcrumb I18n.t('dashboards.index'), :root_url, title: I18n.t('back_to_home_page')
  add_breadcrumb I18n.t('m_categories.list'), :admins_m_categories_path, title: I18n.t('m_categories.list')

  # Lists all MCategories
  def index
    service = Admins::MCategoryService.new(nil)
    @m_categories = service.category_index

    return unless @m_categories.blank?

    flash[:alert] = I18n.t('m_categories.content_not_found')
  end

  # Displays a specific MCategory
  def show
    service = Admins::MCategoryService.new(params)
    @m_category = service.fetch_category

    flash[:alert] = I18n.t('m_categories.content_not_found') if @m_category.blank?
    add_breadcrumb I18n.t('m_categories.show_category')
  end

  # Initializes a new MCategory form
  def new
    @m_category = MCategory.new
    @m_category.build_m_category_gift_info
    add_breadcrumb I18n.t('m_categories.new_category'), new_admins_m_category_path
  end

  # Handles the creation of a new MCategory
  def create
    service = Admins::MCategoryService.new(category_params)
    @m_category = service.category_create
    set_admin(@m_category, current_user_admin)
    if @m_category.save
      flash[:success] = I18n.t('flash.created_successfully')
      redirect_to admins_m_categories_path
    else
      # flash.now[:error] = @m_category.errors.full_messages
      render :new, status: :unprocessable_entity
    end
  end

  # Fetches an existing category for editing
  def edit
    @m_category = MCategory.friendly.find(params[:id])
    add_breadcrumb @m_category.category_name, admins_m_category_path(@m_category)
    add_breadcrumb I18n.t('m_categories.edit_category'), edit_admins_m_category_path(@m_category)
  end

  # Updates an existing MCategory
  def update
    service = Admins::MCategoryService.new(params)
    @m_category = service.fetch_category
    # Checking parameters to remove banner image and present image from DB (Harshita - 13-02-2025)
    @m_category.banner_image.purge if params[:m_category][:remove_banner_image] == 'true'
    @m_category.m_category_gift_info.present_image.purge if params[:m_category][:m_category_gift_info_attributes][:remove_present_image] == 'true'
    if @m_category.update(category_params.merge(updated_by: current_user_admin.id))
      flash[:success] = I18n.t('flash.updated_successfully')
      redirect_to admins_m_category_path(@m_category) # Redirect to show page or categories index
    else
      # flash.now[:error] = @m_category.errors.full_messages
      render :edit, status: :unprocessable_entity
    end
  end

  # Deletes an MCategory if no associated MClasses exist
  def destroy
    service = Admins::MCategoryService.new(params)
    @m_category = service.fetch_category
    if @m_category.m_classes.present?
      render json: { associated_with_class: true }, status: :unprocessable_entity
    else
      @m_category.destroy
      flash[:success] = I18n.t('flash.deleted_successfully')
      render json: { associated_with_class: false }, status: :ok
    end
  end

  private

  # Strong parameters to ensure only permitted attributes are submitted
  def category_params
    params.require(:m_category).permit(:category_code, :category_name, :subtitle, :banner_image, :other_comments, :priority, :status, :other_contents, m_category_gift_info_attributes: %i[id present_image present_contents _destroy])
  end
end
