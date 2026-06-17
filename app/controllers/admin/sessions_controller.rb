module Admin
  class SessionsController < BaseController
    skip_before_action :require_admin, only: %i[new create]

    def new
      return redirect_to admin_root_path if current_admin_user

      render inertia: "Admin/Login", props: { create_path: admin_login_path }
    end

    def create
      admin = AdminUser.find_by(email: params[:email].to_s.strip.downcase)

      if admin&.authenticate(params[:password])
        reset_session
        session[:admin_user_id] = admin.id
        redirect_to admin_root_path, notice: "Willkommen, #{admin.email}."
      else
        redirect_to admin_login_path, alert: "Login fehlgeschlagen."
      end
    end

    def destroy
      reset_session
      redirect_to admin_login_path, notice: "Abgemeldet."
    end
  end
end
