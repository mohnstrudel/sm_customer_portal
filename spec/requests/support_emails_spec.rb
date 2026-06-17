require "rails_helper"

RSpec.describe "Support emails", type: :request do
  it "requires authentication" do
    get new_support_email_path
    expect(response).to redirect_to(login_path)
  end

  context "when signed in" do
    before do
      token = MagicLinkToken.issue!(email: "kunde@example.com", order_number: "SM-1001")
      get magic_link_verify_path(token: token.token)
    end

    it "renders the contact form" do
      get new_support_email_path
      expect(response).to have_http_status(:ok)
    end

    it "sends the support email" do
      expect do
        post support_email_path, params: { subject: "Frage", order_ref: "SM-1001", message: "Wo ist meine Bestellung?" }
      end.to have_enqueued_mail(SupportMailer, :contact)
      expect(response).to redirect_to(new_support_email_path)
    end

    it "rejects an empty message" do
      expect do
        post support_email_path, params: { subject: "Frage", message: "  " }
      end.not_to have_enqueued_mail(SupportMailer, :contact)
      expect(response).to redirect_to(new_support_email_path)
    end
  end
end
