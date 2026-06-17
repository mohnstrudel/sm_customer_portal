require "rails_helper"

RSpec.describe Tracking::OrderView do
  let!(:step1) { create(:warehouse_step, position: 1, visual: "factory", title: { "de" => "In Produktion" }) }
  let!(:step2) do
    create(:warehouse_step, position: 2, visual: "warehouse",
                            title: { "de" => "Warenlager China" }, eta_text: { "de" => "~5 Tage" })
  end

  before { WarehouseMapping.create!(storemate_warehouse_id: "wh_fnc", warehouse_step: step2) }

  def order_in(warehouse_id, **overrides)
    StoreMate::Order.new(**{
      id: "SM-1", number: "SM-1", email: "a@example.com",
      placed_at: Time.zone.local(2026, 6, 12),
      current_warehouse: StoreMate::Warehouse.new(id: warehouse_id, title: "W", description: ""),
      items: [StoreMate::LineItem.new(product_id: "p1", name: "Aoi", variant: "1/7", quantity: 1)],
      total: "€129,00",
    }.merge(overrides))
  end

  it "serializes order, status and journey" do
    view = described_class.call(order_in("wh_fnc"))

    expect(view[:id]).to eq("SM-1")
    expect(view[:placed_at]).to eq("12.06.2026")
    expect(view[:total]).to eq("€129,00")
    expect(view[:title]).to eq("Aoi")
    expect(view[:status][:label]).to eq("Warenlager China")
    expect(view[:status][:visual]).to eq("warehouse")
    expect(view[:status][:unmapped]).to be(false)

    states = view[:journey][:steps].map { |s| [s[:title], s[:state]] }
    expect(states).to eq([["In Produktion", "done"], ["Warenlager China", "active"]])

    active = view[:journey][:steps].find { |s| s[:state] == "active" }
    expect(active[:eta]).to eq("~5 Tage")
  end

  it "flags unmapped orders with a neutral status" do
    view = described_class.call(order_in("wh_ghost", items: [], total: nil))

    expect(view[:status][:unmapped]).to be(true)
    expect(view[:status][:label]).to eq(I18n.t("tracking.updating"))
  end
end
