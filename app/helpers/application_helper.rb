# module ApplicationHelper
module ApplicationHelper
  include ThemeHelper

  # Variables
  @mode_switch_enabled = false
  @mode_default = 'light'

  @@direction = 'ltr' # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)

  @@html_attributes = {} # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
  @html_classes = {}

  # Keep page level assets
  @@javascript_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
  @@css_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
  @@vendor_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)

  def init
    @@html_attributes = {} # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
    @html_classes = {}

    @@javascript_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
    @@css_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
    @@vendor_files = [] # rubocop:disable Style/ClassVars (Harshita - 14-02-2025)
  end

  # Get HTML attributes values
  def init_values
    Rails.configuration.settings.KT_THEME
  end

  def star_rating(rating)
    full_star = '<i class="bi bi-star-fill text-warning"></i>'
    empty_star = '<i class="bi bi-star text-secondary"></i>'

    filled_stars = full_star * rating.to_i
    unfilled_stars = empty_star * (5 - rating.to_i)

    (filled_stars + unfilled_stars).html_safe
  end

  # Add HTML attributes by scope
  def add_html_attribute(scope, name, value)
    @@html_attributes[scope] ||= {}
    @@html_attributes[scope][name] = value
  end

  # Add HTML class by scope
  def add_html_class(scope, value)
    @html_classes[scope] ||= []
    return if value.in?(@html_classes[scope])

    @html_classes[scope] << value
  end

  # Print HTML attributes for the HTML template
  def print_html_attributes(scope)
    attributes ||= []
    if scope.in?(@@html_attributes)
      @@html_attributes[scope].each do |key, value|
        attributes << format('%<key>s="%<value>s"', key: key, value: value)
      end
    end
    attributes.reject(&:empty?).join(' ')
  end

  # Print HTML classes for the HTML template
  def print_html_classes(scope, full = true)
    return '' if @html_classes.blank?
    return unless scope.in?(@html_classes)

    classes = @html_classes[scope].reject(&:empty?).join(' ')

    return format('class="%<class_name>s"', class_name: classes) if full

    classes
  end

  # Get SVG icon content
  def get_svg_icon(path, class_names = 'svg-icon', folder = 'lib/assets/media/icons/')
    svg = File.open(folder + path, 'rb') do |file|
      raw file.read
    end
    format('<span class="%<class_name>s">%<svg_content>s</span>', class_name: class_names, svg_content: svg).html_safe
  end

  # Get an assets path in assets folder by path
  def asset(path)
    return path if path.include? '//'

    asset_path(path)
  end

  # Include the fonts from settings
  def include_fonts
    content = ''
    Rails.configuration.settings.KT_THEME_ASSETS[:fonts].each do |url|
      content += stylesheet_link_tag url
    end
    content
  end

  # Add multiple vendors to the page by name. Refer to settings KT_THEME_VENDORS
  def add_vendors(vendors)
    vendors.each do |value|
      # Skip duplicate entry
      @@vendor_files.append(value) unless value.in?(@@vendor_files)
    end
    @@vendor_files
  end

  # Get vendor files from settings. Refer to settings KT_THEME_VENDORS
  def get_vendors(type)
    files = []
    @@vendor_files.each do |vendor|
      vendors = Rails.configuration.settings.KT_THEME_VENDORS[vendor.to_sym]
      next unless type.to_sym.in?(vendors)

      vendors[type.to_sym].each do |path|
        files.append(asset(path))
      end
    end
    files.uniq
  end

  # Get custom js files from the settings
  def custom_js_files
    @@javascript_files
  end

  # Get custom css files from the settings
  def custom_css_files
    @@css_files
  end

  # For Display Custom Error Message
  def display_error_messages(errors, fields = [])
    # Collect error messages for the specified fields
    error_message = fields.flat_map do |field|
      # Extract the field name
      name = field.to_s.split('.').last

      # Fetch the localized name for the field
      localized_name = I18n.t("activerecord.attributes.#{errors.instance_variable_get(:@base).class.name.underscore}.#{name}", default: name.to_s.humanize)
      # Build the full error message
      errors.messages[field]&.map { |error| "#{localized_name} #{error}" }
    end.compact

    # Join messages with the Japanese conjunction if there are multiple errors
    error_message.empty? ? '' : error_message.join(I18n.t('activerecord.errors.messages.conjunction', default: ' および '))
  end
end
