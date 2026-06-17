module Authentication
  extend ActiveSupport::Concern

  included do
    before_action :resume_session
    before_action :require_authentication
    helper_method :authenticated?, :current_customer
  end

  class_methods do
    def allow_unauthenticated_access(**options)
      skip_before_action :require_authentication, **options
    end
  end

  private

  def authenticated?
    Current.session.present?
  end

  def current_customer
    Current.customer
  end

  # Always runs: restores Current from a valid session cookie and slides the
  # 6-month window. Never redirects, so it works on public pages too.
  def resume_session
    return if Current.session

    token = cookies.signed[:session_token]
    session = token && Session.find_active(token)
    return unless session

    Current.session = session
    Current.customer = session.customer
    session.slide!
  end

  def require_authentication
    redirect_to login_path, alert: I18n.t("auth.login_required") unless authenticated?
  end

  def start_new_session_for(customer)
    session = Session.start!(customer:, user_agent: request.user_agent, ip: request.remote_ip)
    Current.session = session
    Current.customer = customer
    cookies.signed.permanent[:session_token] = {
      value: session.token,
      httponly: true,
      same_site: :lax,
      secure: Rails.env.production?,
    }
    session
  end

  def terminate_session
    Current.session&.destroy
    Current.session = nil
    Current.customer = nil
    cookies.delete(:session_token)
  end
end
