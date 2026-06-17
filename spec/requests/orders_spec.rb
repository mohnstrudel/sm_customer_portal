require "rails_helper"

RSpec.describe "Orders", type: :request do
  before do
    token = MagicLinkToken.issue!(email: "kunde@example.com", order_number: "SM-1001")
    get magic_link_verify_path(token: token.token)
  end

  it "shows the customer's own order" do
    get order_path("SM-1001")
    expect(response).to have_http_status(:ok)
  end

  it "does not show another customer's order" do
    get order_path("SM-2001") # belongs to test@handsomecake.com
    expect(response).to redirect_to(root_path)
  end
end
