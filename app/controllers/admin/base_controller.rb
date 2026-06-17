module Admin
  # Internal staff area. Uses its own session (`session[:admin_user_id]`),
  # separate from the customer magic-link auth, which we skip here.
  class BaseController < ApplicationController
    skip_before_action :resume_session
    skip_before_action :require_authentication
    before_action :require_admin

    inertia_share do
      { admin: current_admin_user && { email: current_admin_user.email } }
    end

    helper_method :current_admin_user

    private

    def current_admin_user
      return Current.admin_user if Current.admin_user
      return nil unless session[:admin_user_id]

      Current.admin_user = AdminUser.find_by(id: session[:admin_user_id])
    end

    def require_admin
      redirect_to admin_login_path unless current_admin_user
    end
  end
end
