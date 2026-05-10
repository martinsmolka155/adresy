require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_mailer/railtie"
require "action_view/railtie"
require "rails/test_unit/railtie"
require "sprockets/railtie"

Bundler.require(*Rails.groups)

module Adresy2
  class Application < Rails::Application
    config.load_defaults 8.0

    config.encoding = "utf-8"
    config.filter_parameters += [:password]

    config.autoload_lib(ignore: %w[assets tasks templates])

    config.active_record.schema_format = :ruby

    config.time_zone = "Prague"
    config.i18n.default_locale = :cs
    config.i18n.available_locales = [:cs, :en]
  end
end
