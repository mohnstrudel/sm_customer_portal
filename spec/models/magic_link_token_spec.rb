require "rails_helper"

RSpec.describe MagicLinkToken do
  describe ".issue!" do
    it "returns the raw token but stores only its digest" do
      token = MagicLinkToken.issue!(email: "a@example.com", order_number: "SM-1")
      expect(token.token).to be_present
      expect(token.token_digest).to eq(Digest::SHA256.hexdigest(token.token))
      expect(token.token_digest).not_to eq(token.token)
    end

    it "expires in 15 minutes" do
      token = MagicLinkToken.issue!(email: "a@example.com", order_number: "SM-1")
      expect(token.expires_at).to be_within(5.seconds).of(15.minutes.from_now)
    end
  end

  describe ".find_valid" do
    let(:token) { MagicLinkToken.issue!(email: "a@example.com", order_number: "SM-1") }

    it "finds an unconsumed, unexpired token by its raw value" do
      expect(MagicLinkToken.find_valid(token.token)).to eq(token)
    end

    it "returns nil for an unknown token" do
      expect(MagicLinkToken.find_valid("nope")).to be_nil
    end

    it "returns nil for an expired token" do
      token.update_column(:expires_at, 1.minute.ago)
      expect(MagicLinkToken.find_valid(token.token)).to be_nil
    end

    it "returns nil for a consumed token" do
      raw = token.token
      token.consume!
      expect(MagicLinkToken.find_valid(raw)).to be_nil
    end
  end
end
