# MClass Service
class Admins::MClassService < BaseService
  def initialize(params)
    super() # Call the parent class's initialize
    @params = params
  end

  def class_index
    MClass.includes(:m_class_type, :m_category).order(:class_number).load # Ordering it by number to protect the index after update
  end

  # Initializing class object with params
  def class_create
    @m_class = MClass.new(@params)
    @m_class
  end

  # Fetching class with associated records
  def class_show
    @m_class = MClass.includes(:m_class_type, :m_category, :m_class_settings).friendly.find(@params[:id])
    @m_class_attachments = @m_class.m_class_attachments.where(deleted: false).order(:priority) if @m_class.m_class_attachments.present?
    # Fetch all class settings once and filter in the view
    @class_settings = @m_class.m_class_settings.with_time_settings.ordered_by_panel
    { m_class: @m_class, m_class_attachments: @m_class_attachments, class_settings: @class_settings }
  end

  # By default class time settings creation
  def default_class_setting(m_class)
    { 'AM' => 3, 'PM' => 5 }.each do |meridian_time, count|
      count.times do |panel|
        m_class.m_class_settings.create!(
          meridian_time: meridian_time,
          panel: "#{panel + 1} Panel",
          start_time: nil,
          end_time: nil
        )
      end
    end
  end
end
