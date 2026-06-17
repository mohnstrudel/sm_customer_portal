class ApplicationController < ActionController::Base
  include Authentication

  before_action :set_csrf_cookie

  inertia_share do
    {
      auth: { customer: current_customer && { email: current_customer.email } },
      flash: { notice: flash.notice, alert: flash.alert },
      locale: I18n.locale.to_s,
    }
  end

  private

  # Expose the CSRF token to Inertia's axios client (reads XSRF-TOKEN cookie).
  def set_csrf_cookie
    cookies["XSRF-TOKEN"] = { value: form_authenticity_token, same_site: :lax }
  end
end
