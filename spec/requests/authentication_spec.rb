require "rails_helper"

RSpec.describe "Authentication", type: :request do
  it "redirects anonymous visitors to the login page" do
    get root_path
    expect(response).to redirect_to(login_path)
  end

  it "lets a customer in after following a magic link, then logs them out" do
    token = MagicLinkToken.issue!(email: "kunde@example.com", order_number: "SM-1001")

    get magic_link_verify_path(token: token.token) # sets the session cookie
    get root_path
    expect(response).to have_http_status(:ok)

    delete logout_path
    get root_path
    expect(response).to redirect_to(login_path)
  end

  it "renders the login page for anonymous visitors" do
    get login_path
    expect(response).to have_http_status(:ok)
  end
end
