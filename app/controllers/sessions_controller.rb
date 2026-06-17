class SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[new]

  def new
    return redirect_to root_path if authenticated?

    render inertia: "Auth/Login", props: {
      magic_link_path: magic_link_path,
      t: {
        title: t("auth.login.title"),
        order_number: t("auth.login.order_number"),
        email: t("auth.login.email"),
        submit: t("auth.login.submit"),
        hint: t("auth.login.hint"),
      },
    }
  end

  def destroy
    terminate_session
    redirect_to login_path, notice: t("auth.logged_out")
  end
end
