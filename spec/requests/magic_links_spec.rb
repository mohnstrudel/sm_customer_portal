require "rails_helper"

RSpec.describe "Magic links", type: :request do
  let(:email) { "kunde@example.com" }
  let(:order_number) { "SM-1001" }

  describe "POST /magic_link" do
    it "issues a token and enqueues the email for valid credentials" do
      expect do
        post magic_link_path, params: { email:, order_number: }
      end.to change(MagicLinkToken, :count).by(1)
        .and have_enqueued_mail(CustomerMailer, :magic_link)

      expect(response).to redirect_to(magic_link_sent_path)
    end

    it "responds neutrally and issues nothing for invalid credentials" do
      expect do
        post magic_link_path, params: { email:, order_number: "WRONG" }
      end.not_to change(MagicLinkToken, :count)

      expect(response).to redirect_to(magic_link_sent_path)
    end
  end

  describe "GET /auth/:token" do
    it "consumes the token, creates the customer + session, and redirects home" do
      token = MagicLinkToken.issue!(email:, order_number:)

      expect do
        get magic_link_verify_path(token: token.token)
      end.to change(Customer, :count).by(1).and change(Session, :count).by(1)

      expect(response).to redirect_to(root_path)
      expect(token.reload.consumed_at).to be_present
    end

    it "rejects an invalid token" do
      get magic_link_verify_path(token: "nope")
      expect(response).to redirect_to(login_path)
      expect(Session.count).to eq(0)
    end

    it "rejects an already-consumed token" do
      token = MagicLinkToken.issue!(email:, order_number:)
      raw = token.token
      token.consume!

      get magic_link_verify_path(token: raw)
      expect(response).to redirect_to(login_path)
    end
  end
end
