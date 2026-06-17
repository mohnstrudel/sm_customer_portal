require "rails_helper"

RSpec.describe StoreMate::Cached do
  subject(:client) { described_class.new(source) }

  let(:source) { instance_double(StoreMate::FakeClient) }
  let(:store) { ActiveSupport::Cache::MemoryStore.new }

  before { allow(Rails).to receive(:cache).and_return(store) }

  it "caches orders_for so the source is hit only once" do
    allow(source).to receive(:orders_for).with(email: "a@example.com").and_return([:order])
    2.times { client.orders_for(email: "a@example.com") }
    expect(source).to have_received(:orders_for).once
  end

  it "scopes the order cache by email" do
    allow(source).to receive(:order).and_return(:order)
    client.order(id: "SM-1", email: "a@example.com")
    client.order(id: "SM-1", email: "b@example.com")
    expect(source).to have_received(:order).twice
  end

  it "caches the warehouse list" do
    allow(source).to receive(:warehouses).and_return([:wh])
    2.times { client.warehouses }
    expect(source).to have_received(:warehouses).once
  end

  it "never caches the credential check" do
    allow(source).to receive(:verify_credentials).and_return(true)
    2.times { client.verify_credentials(order_number: "SM-1", email: "a@example.com") }
    expect(source).to have_received(:verify_credentials).twice
  end
end
