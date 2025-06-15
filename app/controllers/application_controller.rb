# The application controller for application
class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  # Set the locale for every request before any action is processed
  before_action :set_locale

  def initialize
    super
    set_locale
    init_theme_mode
    init_theme_direction
    init_layout
    helpers.add_vendors(%w[formvalidator tinymce])
  end

  def set_locale
    # Set local for app
    I18n.locale = when_production? ? 'ja' : 'ja'
  end

  # Init theme mode option from settings
  def init_theme_mode
    helpers.theme_mode_switch(Rails.configuration.settings.KT_THEME_MODE_SWITCH_ENABLED)
    helpers.default_theme_mode(Rails.configuration.settings.KT_THEME_MODE_DEFAULT)
  end

  # Init theme direction option (RTL or LTR) from settings
  # Init RTL html attributes by checking if RTL is enabled.
  # This function is being called for the html tag
  def init_theme_direction
    helpers.theme_direction(Rails.configuration.settings.KT_THEME_DIRECTION)
  end

  # Init layout html attributes and classes
  def init_layout
    helpers.add_html_attribute('body', 'id', 'kt_app_body')
    helpers.add_html_attribute('body', 'data-kt-name', helpers.init_values)
  end

  def when_production?
    Rails.env == 'production'
  end
end
