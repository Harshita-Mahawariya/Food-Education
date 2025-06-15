require_relative "boot"

require "rails/all"

# Require the gems listed in Gemfile, including any gems
# you've limited to :test, :development, or :production.
Bundler.require(*Rails.groups)

module ShokuikuAdmin
  class Application < Rails::Application
    # Initialize configuration defaults for originally generated Rails version.
    config.load_defaults 8.0

    # Query log tags for ActiveRecord.
    config.active_record.query_log_tags_enabled = true
    config.active_record.query_log_tags = [ :application, :controller, :action, :job ]

    # Time zone settings.
    config.time_zone = "Asia/Tokyo"
    config.active_record.default_timezone = :local

    # Custom configuration for Keenthemes application.
    config.settings = config_for(:settings)

    # Asset paths.
    config.assets.paths += [
      Rails.root.join("lib", "assets", "css"),
      Rails.root.join("lib", "assets", "js"),
      Rails.root.join("lib", "assets", "media"),
      Rails.root.join("lib", "assets", "plugins"),
      Rails.root.join("app", "assets", "media")
    ]
    config.assets.enabled = true

    # Autoload configurations.
    config.autoload_lib(ignore: %w[assets tasks])

    # I18n configuration.
    config.i18n.load_path += Dir[Rails.root.join("config", "locales", "**", "*.yml")]

    # Remove duplicate paths in I18n load path.
    config.i18n.load_path.uniq!

    env_file = File.join(Rails.root, "config", "config_env.yml")
    YAML.load(File.open(env_file)).each do |key, value|
      ENV[key.to_s] = value
    end if File.exist?(env_file) && Rails.env.upcase == "DEVELOPMENT" || "TEST"

    # Set the default locale to Japanese.
    config.i18n.default_locale = :ja

    # Define available locales.
    config.i18n.available_locales = [ :en, :ja ]

    # Enable fallbacks for missing translations.
    config.i18n.fallbacks = true
  end
end
