require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_record/railtie"
require "action_controller/railtie"
require "action_view/railtie"
require "action_mailer/railtie"

Bundler.require(*Rails.groups)

module Nook
  class Application < Rails::Application
    config.load_defaults 7.1
    config.autoload_lib(ignore: %w[assets tasks])
    config.active_record.sqlite3_production_warning = false

    config.secret_key_base = ENV.fetch("SECRET_KEY_BASE") {
      "cenius-dev-b8d4e7f1a2c30954fe7809de3f6a2b1c8457d3e9b2a064f1873d5c9a1b2467"
    }
  end
end
