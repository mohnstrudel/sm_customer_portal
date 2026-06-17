require "rails_helper"

RSpec.describe Session do
  let(:customer) { create(:customer) }

  describe ".start!" do
    it "returns the raw token but stores only its digest" do
      session = Session.start!(customer:)
      expect(session.token).to be_present
      expect(session.token_digest).to eq(Digest::SHA256.hexdigest(session.token))
    end

    it "opens a 6-month window" do
      session = Session.start!(customer:)
      expect(session.expires_at).to be_within(1.minute).of(6.months.from_now)
    end
  end

  describe ".find_active" do
    it "finds an unexpired session by its raw token" do
      session = Session.start!(customer:)
      expect(Session.find_active(session.token)).to eq(session)
    end

    it "returns nil once expired" do
      session = Session.start!(customer:)
      session.update_column(:expires_at, 1.minute.ago)
      expect(Session.find_active(session.token)).to be_nil
    end
  end

  describe "#slide!" do
    it "pushes the expiry forward and updates last_seen_at" do
      session = Session.start!(customer:)
      session.update_columns(expires_at: 1.day.from_now, last_seen_at: 1.day.ago)
      session.slide!
      expect(session.reload.expires_at).to be_within(1.minute).of(6.months.from_now)
      expect(session.last_seen_at).to be_within(5.seconds).of(Time.current)
    end
  end
end
