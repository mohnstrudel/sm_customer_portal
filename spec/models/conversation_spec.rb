require "rails_helper"

RSpec.describe Conversation do
  let(:customer) { create(:customer) }

  describe ".current_for" do
    it "creates an active conversation when none exists" do
      expect { Conversation.current_for(customer) }.to change { customer.conversations.active.count }.by(1)
    end

    it "reuses the existing active conversation" do
      first = Conversation.current_for(customer)
      expect(Conversation.current_for(customer)).to eq(first)
    end
  end

  describe ".start_new_for" do
    it "archives the current chat and opens a fresh one" do
      old = Conversation.current_for(customer)
      fresh = Conversation.start_new_for(customer)

      expect(old.reload).to be_archived
      expect(fresh).to be_active
      expect(customer.conversations.active.count).to eq(1)
    end
  end

  it "allows only one active conversation per customer" do
    Conversation.create!(customer:)
    expect { Conversation.create!(customer:) }.to raise_error(ActiveRecord::RecordNotUnique)
  end
end
