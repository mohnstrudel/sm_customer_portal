require "rails_helper"

RSpec.describe Tracking::Resolver do
  let!(:step1) { create(:warehouse_step, position: 1, visual: "factory", title: { "de" => "In Produktion" }) }
  let!(:step2) { create(:warehouse_step, position: 2, visual: "warehouse", title: { "de" => "Warenlager China" }) }
  let!(:step3) { create(:warehouse_step, position: 3, visual: "delivered", title: { "de" => "Geliefert" }) }

  before { WarehouseMapping.create!(storemate_warehouse_id: "wh_fnc", warehouse_step: step2) }

  def order_in(warehouse_id)
    StoreMate::Order.new(
      id: "O1", number: "O1", email: "a@example.com", placed_at: Time.current,
      current_warehouse: StoreMate::Warehouse.new(id: warehouse_id, title: "W", description: ""),
      items: [], total: nil,
    )
  end

  it "marks the mapped step active, earlier done, later upcoming" do
    journey = described_class.new.journey_for(order_in("wh_fnc"))

    expect(journey.unmapped).to be(false)
    expect(journey.steps.map { |s| [s.position, s.state] }).to eq([[1, :done], [2, :active], [3, :upcoming]])
  end

  it "flags an unmapped warehouse and shows every step as upcoming" do
    journey = described_class.new.journey_for(order_in("wh_unknown"))

    expect(journey.unmapped).to be(true)
    expect(journey.steps.map(&:state).uniq).to eq([:upcoming])
  end
end
