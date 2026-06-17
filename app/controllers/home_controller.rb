class HomeController < ApplicationController
  def index
    render inertia: "Home/Index", props: { message: t("home.welcome") }
  end
end
