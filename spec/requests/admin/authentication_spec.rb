require "rails_helper"

RSpec.describe "Admin authentication", type: :request do
  let!(:admin) { AdminUser.create!(email: "admin@example.com", password: "secret123") }

  it "redirects to the admin login when not signed in" do
    get admin_root_path
    expect(response).to redirect_to(admin_login_path)
  end

  it "signs in with valid credentials and reaches the admin area" do
    post admin_login_path, params: { email: admin.email, password: "secret123" }
    expect(response).to redirect_to(admin_root_path)
    follow_redirect!
    expect(response).to have_http_status(:ok)
  end

  it "rejects bad credentials" do
    post admin_login_path, params: { email: admin.email, password: "wrong" }
    expect(response).to redirect_to(admin_login_path)
  end

  it "logs out" do
    post admin_login_path, params: { email: admin.email, password: "secret123" }
    delete admin_logout_path
    get admin_root_path
    expect(response).to redirect_to(admin_login_path)
  end
end
