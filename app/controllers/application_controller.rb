class ApplicationController < ActionController::Base
  before_action :set_sentry_context

  private

  def set_sentry_context
    Sentry.set_extras(params: params.to_unsafe_h, url: request.url) if defined?(Sentry)
  end
end
