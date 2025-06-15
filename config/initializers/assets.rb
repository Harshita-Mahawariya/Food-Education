# Be sure to restart your server when you modify this file.

# Version of your assets, change this if you want to expire all your assets.
Rails.application.config.assets.version = "1.0"

# Add additional assets to the asset load path.
# Rails.application.config.assets.paths << Emoji.images_path
Rails.application.config.assets.paths += [ Rails.root.join("app", "assets", "images") ]
Rails.application.config.assets.precompile += %w[
  style.bundle.css
  scripts.bundle.js
]

Rails.application.config.assets.paths += [
  Rails.root.join("app", "assets", "stylesheets"),
  Rails.root.join("app", "assets", "javascripts")
]
Rails.application.config.assets.precompile += %w[
  plugins/global/plugins.bundle.css
  css/style.bundle.css
  css/style.bundle.rtl.css
  js/global/plugins.bundle.js
  js/scripts.bundle.js
]
Rails.application.config.assets.precompile += %w[
  global/plugins.bundle.css
  style.bundle.css
  scripts.bundle.js
  plugins.bundle.js
]
