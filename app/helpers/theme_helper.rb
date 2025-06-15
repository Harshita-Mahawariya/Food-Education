# Theme helper to define methods precisely written for theme
module ThemeHelper
  # Created common flash_class for all notice, success, error & alert.
  def flash_class(level)
    classes = { notice: 'alert alert-success', success: 'alert alert-success', error: 'alert alert-danger', alert: 'alert alert-danger' }
    classes[level.to_sym] || 'alert alert-info' # Default for unknown types
  end

  # Get SVG icon content
  def get_svg_icon(path, class_names = 'svg-icon', folder = 'lib/assets/media/icons/')
    svg = File.open(folder + path, 'rb') do |file|
      raw file.read
    end
    format('<span class="%<class_name>s">%<svg_content>s</span>', class_name: class_names, svg_content: svg).html_safe
  end

  # Theme mode settings
  def theme_mode_switch(flag)
    @mode_switch_enabled = flag
  end

  def default_theme_mode(mode)
    @mode_default = mode
  end

  def current_theme_mode
    @mode_default
  end

  # Direction settings (LTR/RTL)
  def theme_direction(direction)
    @@direction = direction # rubocop:disable Style/ClassVars
  end

  def rtl_direction?
    @@direction.downcase == 'rtl'
  end

  # Modify CSS file name for RTL support
  def extend_css_filename(path)
    rtl_direction? ? path.gsub('.css', '.rtl.css') : path
  end

  # Include assets
  def include_favicon
    favicon_link_tag asset_path(Rails.configuration.settings.KT_THEME_ASSETS[:favicon])
  end

  # Include the fonts from settings
  def include_fonts
    content = ''
    Rails.configuration.settings.KT_THEME_ASSETS[:fonts].each do |url|
      content += stylesheet_link_tag url
    end
    content
  end

  # Get the global assets
  def get_global_assets(type)
    files = []
    Rails.configuration.settings.KT_THEME_ASSETS[type.to_sym].each do |file|
      if type == 'css'
        # Modify css file name suffix based on the RTL or dark mode settings
        files.append(extend_css_filename(file))
      else
        files.append(file)
      end
    end
    files
  end
end
