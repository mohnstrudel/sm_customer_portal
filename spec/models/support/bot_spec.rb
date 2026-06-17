require "rails_helper"

RSpec.describe Support::Bot do
  let(:customer) { create(:customer, email: "kunde@example.com") }
  let(:conversation) { create(:conversation, customer:) }

  before { create(:message, conversation:, role: "user", content: "Wo ist meine Bestellung?") }

  context "without an API key" do
    before do
      allow(ENV).to receive(:[]).and_call_original
      allow(ENV).to receive(:[]).with("ANTHROPIC_API_KEY").and_return(nil)
    end

    it "degrades gracefully to a stub reply" do
      expect(described_class.reply(conversation:, customer:)).to include("nicht konfiguriert")
    end
  end

  context "with an API key" do
    let(:block) { double(type: "text", text: "Deine Bestellung ist unterwegs!") }
    let(:response) { double(content: [block]) }
    let(:messages_api) { double(create: response) }
    let(:client) { double(messages: messages_api) }

    before do
      allow(ENV).to receive(:[]).and_call_original
      allow(ENV).to receive(:[]).with("ANTHROPIC_API_KEY").and_return("sk-test")
      allow(Anthropic::Client).to receive(:new).and_return(client)
    end

    it "returns the model's text reply" do
      expect(described_class.reply(conversation:, customer:)).to eq("Deine Bestellung ist unterwegs!")
    end

    it "scopes the order context to the signed-in customer" do
      expect(StoreMate.client).to receive(:orders_for).with(email: "kunde@example.com").and_call_original
      described_class.reply(conversation:, customer:)
    end
  end
end
