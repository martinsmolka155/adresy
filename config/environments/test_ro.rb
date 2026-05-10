puts("RUNNING TEST_RO environment")
Adresy2::Application.configure do
  # environment pro read-only testy v ostre databazi

  # Settings specified here will take precedence over those in config/application.rb

  # Log error messages when you accidentally call methods on nil
  config.whiny_nils = true

  # Code is not reloaded between requests
  config.cache_classes = true

# Show full error reports and disable caching
  config.consider_all_requests_local = true
  config.action_controller.perform_caching = false

  # Raise exceptions instead of rendering exception templates
  config.action_dispatch.show_exceptions = false

  # Disable request forgery protection in test environment
  config.action_controller.allow_forgery_protection = false

  # Tell Action Mailer not to deliver emails to the real world.
  # The :test delivery method accumulates sent emails in the
  # ActionMailer::Base.deliveries array.
  config.action_mailer.delivery_method = :test

  # Raise exception on mass assignment protection for Active Record models
  config.active_record.mass_assignment_sanitizer = :strict

  # Print deprecation notices to the stderr
  config.active_support.deprecation = :stderr

  # Configure static asset server for tests with Cache-Control for performance
  # config.serve_static_files = true
  config.public_file_server.enabled = true
  config.static_cache_control = "public, max-age=3600"

  # See everything in the log (default is :info)
  config.log_level = :debug

  # Enable locale fallbacks for I18n (makes lookups for any locale fall back to
  # the I18n.default_locale when a translation can not be found)
  config.i18n.fallbacks = true

  # Send deprecation notices to registered listeners
  config.active_support.deprecation = :stderr

  # Log the query plan for queries taking more than this (works
  # with SQLite, MySQL, and PostgreSQL)
  # config.active_record.auto_explain_threshold_in_seconds = 0.5

  config.eager_load = false
end
