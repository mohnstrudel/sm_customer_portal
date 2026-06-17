require "rails_helper"

RSpec.describe "Customer dashboard", type: :request do
  it "requires authentication" do
    get root_path
    expect(response).to redirect_to(login_path)
  end

  it "renders the signed-in customer's orders" do
    token = MagicLinkToken.issue!(email: "kunde@example.com", order_number: "SM-1001")
    get magic_link_verify_path(token: token.token)

    get root_path
    expect(response).to have_http_status(:ok)
  end
end
