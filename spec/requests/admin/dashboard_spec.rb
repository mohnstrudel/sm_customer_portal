require "rails_helper"

RSpec.describe "Admin dashboard", type: :request do
  it "requires admin authentication" do
    get admin_root_path
    expect(response).to redirect_to(admin_login_path)
  end

  it "renders the live preview when signed in" do
    admin = AdminUser.create!(email: "admin@example.com", password: "secret123")
    post admin_login_path, params: { email: admin.email, password: "secret123" }

    get admin_root_path
    expect(response).to have_http_status(:ok)
  end
end
