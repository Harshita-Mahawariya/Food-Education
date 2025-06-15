# Add custom locale files to the load path
I18n.load_path += Dir[Rails.root.join("lib", "locale", "*.{rb,yml}")]

# Define the locales supported by the application
I18n.available_locales = %i[en ja]

# Set the default locale to Japanese
I18n.default_locale = :ja
