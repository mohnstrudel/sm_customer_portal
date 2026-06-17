class ApplicationController < ActionController::Base
  include Authentication

  before_action :set_csrf_cookie
  before_action :set_locale

  inertia_share do
    {
      auth: { customer: current_customer && { email: current_customer.email } },
      flash: { notice: flash.notice, alert: flash.alert },
      locale: I18n.locale.to_s,
      nav: {
        orders: t("nav.orders"),
        chat: t("nav.chat"),
        email: t("nav.email"),
        logout: t("nav.logout"),
      },
      set_locale_paths: { de: set_locale_path("de"), en: set_locale_path("en") },
    }
  end

  private

  # Expose the CSRF token to Inertia's axios client (reads XSRF-TOKEN cookie).
  def set_csrf_cookie
    cookies["XSRF-TOKEN"] = { value: form_authenticity_token, same_site: :lax }
  end

  def set_locale
    requested = session[:locale]&.to_sym
    I18n.locale = I18n.available_locales.include?(requested) ? requested : I18n.default_locale
  end
end
