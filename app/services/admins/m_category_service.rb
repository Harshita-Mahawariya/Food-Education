# MCategory Service
class Admins::MCategoryService < BaseService
  def initialize(params)
    super() # Call the parent class's initialize
    @params = params
  end

  def category_index
    MCategory.order(:category_code).load # Ordering it by code to protect the index after update
  end

  # Initializing the object with params
  def category_create
    @category = MCategory.new(@params)
    @category
  end

  # Fetching the category
  def fetch_category
    @category = MCategory.friendly.find(@params[:id])
    @category
  end
end
