require "rails_helper"

RSpec.describe StoreMate::FakeClient do
  subject(:client) { described_class.new }

  it "accepts a seeded order/email pair" do
    expect(client.verify_credentials(order_number: "SM-1001", email: "kunde@example.com")).to be(true)
  end

  it "is case-insensitive on the email" do
    expect(client.verify_credentials(order_number: "SM-1001", email: "KUNDE@example.com")).to be(true)
  end

  it "rejects an unknown order number" do
    expect(client.verify_credentials(order_number: "WRONG", email: "kunde@example.com")).to be(false)
  end

  it "rejects an unknown email" do
    expect(client.verify_credentials(order_number: "SM-1001", email: "stranger@example.com")).to be(false)
  end
end
