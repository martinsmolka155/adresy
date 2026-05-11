require "active_support/core_ext/integer/time"

Rails.application.configure do
  config.enable_reloading = false
  config.eager_load = true
  config.consider_all_requests_local = false
  config.action_controller.perform_caching = true

  # App is reached via multiple hostnames (adresy2.example.com via nginx-ssl,
  # SERVER-IP-REDACTED:8086 via port-forward). Port-forward rewrites Host header,
  # so browser Origin won't match Rails' base_url. CSRF token check still active.
  config.action_controller.forgery_protection_origin_check = false

  config.public_file_server.enabled = ENV["RAILS_SERVE_STATIC_FILES"].present?

  config.assets.compile = false

  config.force_ssl = ENV["RAILS_FORCE_SSL"] == "true"

  config.log_tags = [:request_id]
  config.logger = ActiveSupport::TaggedLogging.logger(STDOUT) if ENV["RAILS_LOG_TO_STDOUT"].present?
  config.log_level = ENV.fetch("RAILS_LOG_LEVEL", "info").to_sym

  config.cache_store = :solid_cache_store if defined?(SolidCache)
  config.active_job.queue_adapter = ENV.fetch("RAILS_QUEUE_ADAPTER", "async").to_sym

  config.action_mailer.perform_caching = false
  config.action_mailer.delivery_method = :smtp
  config.action_mailer.smtp_settings = {
    address: ENV.fetch("SMTP_ADDRESS", "localhost"),
    port: ENV.fetch("SMTP_PORT", "25").to_i,
    domain: ENV.fetch("SMTP_DOMAIN", "localhost"),
    user_name: ENV["SMTP_USERNAME"],
    password: ENV["SMTP_PASSWORD"],
    authentication: ENV["SMTP_AUTHENTICATION"]&.to_sym,
    enable_starttls_auto: true
  }

  config.i18n.fallbacks = true
  config.active_support.report_deprecations = false

  config.active_record.dump_schema_after_migration = false
end
