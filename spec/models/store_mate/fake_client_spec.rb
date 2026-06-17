require "rails_helper"

RSpec.describe StoreMate::FakeClient do
  subject(:client) { described_class.new }

  describe "#verify_credentials" do
    it { expect(client.verify_credentials(order_number: "SM-1001", email: "kunde@example.com")).to be(true) }
    it { expect(client.verify_credentials(order_number: "SM-1001", email: "KUNDE@example.com")).to be(true) }
    it { expect(client.verify_credentials(order_number: "WRONG", email: "kunde@example.com")).to be(false) }
    it { expect(client.verify_credentials(order_number: "SM-1001", email: "stranger@example.com")).to be(false) }
  end

  describe "#warehouses" do
    it "returns the full warehouse list as value objects" do
      warehouses = client.warehouses
      expect(warehouses).to all(be_a(StoreMate::Warehouse))
      expect(warehouses.map(&:title)).to include("In Production", "China: FNC Warehouse")
    end
  end

  describe "#orders_for" do
    it "returns the customer's orders with their current warehouse" do
      orders = client.orders_for(email: "kunde@example.com")
      expect(orders).to all(be_a(StoreMate::Order))
      expect(orders.map(&:id)).to contain_exactly("SM-1001", "SM-1002")
      expect(orders.map { |o| o.current_warehouse.title }).to include("China: FNC Warehouse", "In Production")
    end

    it "is case-insensitive and empty for unknown emails" do
      expect(client.orders_for(email: "KUNDE@example.com").size).to eq(2)
      expect(client.orders_for(email: "nobody@example.com")).to eq([])
    end
  end

  describe "#order" do
    it "returns the order with items and warehouse for its owner" do
      order = client.order(id: "SM-1001", email: "kunde@example.com")
      expect(order.total).to eq("€129,00")
      expect(order.current_warehouse.title).to eq("China: FNC Warehouse")
      expect(order.items.first.name).to eq("Chocolate Dragon — Midnight Edition")
    end

    it "does not return another customer's order" do
      expect(client.order(id: "SM-2001", email: "kunde@example.com")).to be_nil
    end
  end

  describe "#product" do
    it "returns a product by id" do
      expect(client.product(id: "prod_bear").name).to eq("Caramel Bear Figurine")
    end

    it "returns nil for an unknown product" do
      expect(client.product(id: "nope")).to be_nil
    end
  end

  describe "#recent_orders" do
    it "returns the newest orders across all customers" do
      recent = client.recent_orders(limit: 2)
      expect(recent.size).to eq(2)
      expect(recent.first.id).to eq("SM-1002") # placed most recently
    end
  end
end
