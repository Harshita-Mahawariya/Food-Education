source 'https://rubygems.org'

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem 'rails', '~> 8.0.1'

# Help to create slug id
gem 'friendly_id', '~> 5.5.0'

# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem 'propshaft'

# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'

# Use the Puma web server [https://github.com/puma/puma]
gem 'puma', '>= 5.0'

# Use JavaScript with ESM import maps [https://github.com/rails/importmap-rails]
gem 'importmap-rails', '~> 2.0.3'

# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem 'turbo-rails', '~> 2.0.11'

# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem 'stimulus-rails', '~> 1.3.4'

# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem 'jbuilder', '~> 2.13'

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', '~> 1.2024.2', platforms: %i[windows jruby]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
gem 'solid_cable', '~> 3.0.12'
gem 'solid_cache', '~> 1.0.6'
gem 'solid_queue', '~> 1.1.0'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', '~> 1.18.4', require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem 'kamal', '~> 2.4.0', require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem 'bootstrap', '~> 5.3.3'
gem 'dartsass-rails', '~> 0.5.1'
gem 'devise', '~> 4.9.4'
gem 'image_processing', '>= 1.2'
gem 'rolify', '~> 6.0.1'
gem 'thruster', '~> 0.1.9', require: false

# Translations to JavaScript.
gem 'i18n-js', '~> 4.2.3'

# integrate the TinyMCE editor with the Rails asset pipeline
gem 'tinymce-rails'

# BreadcrumbsOnRails is a simple Ruby on Rails plugin for creating and managing a breadcrumb navigation for a Rails project.
gem 'breadcrumbs_on_rails', '~> 4.1.0'

# Used to read the excel data
gem 'roo', '~> 2.10.0'

# Use to create the excel file
gem 'caxlsx'

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem 'web-console', '~> 4.2.1'
end

group :test do
  # Use system testing [https://guides.rubyonrails.org/testing.html#system-testing]
  gem 'capybara', '~> 3.40.0'
  gem 'database_cleaner-active_record', '~> 2.0'
  gem 'rails-controller-testing'
  gem 'selenium-webdriver', '~> 4.27.0'
  gem 'shoulda-matchers', '~> 5.0'
  gem 'simplecov', '~> 0.22.0', require: false
end

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem 'awesome_print', '~> 1.9.2'
  gem 'debug', '~> 1.9.2', platforms: %i[mri windows], require: 'debug/prelude'

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem 'brakeman', require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem 'rubocop-rails-omakase', '~> 1.0.0', require: false

  # Helps to kill N+1 queries and unused eager loading
  gem 'bullet', '~> 8.0.0'

  # Adds step-by-step debugging and stack navigation capabilities to pry using byebug.
  gem 'pry-byebug', '~> 3.10.1'
  # # Static code analyzer and formatter for Ruby
  # gem "rubocop", "~> 1.62.0"

  # gem "rubocop-rails"
  # Code analyzer for Rails projects to find common mistakes and bad practices
  gem 'rails_best_practices', '~> 1.23.2'

  # Static analysis tool for Ruby code quality reporting
  gem 'rubycritic', '~> 4.9.0'

  # Git hook manager to enforce code quality checks
  gem 'overcommit', '~> 0.64.1'
  # Helps to create fake data
  gem 'faker', '~> 3.5.1'
  gem 'rspec-rails', '~> 6.0'
  # Helps to create object for rspec
  gem 'factory_bot_rails', '~> 6.4.4'
  # The CodeQualityCheck gem integrates code quality checks into Rails project using pre-commit hooks.
  gem 'code_quality_check', '~> 0.1.1'
end
