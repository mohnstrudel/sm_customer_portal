require "rails_helper"

RSpec.describe WarehouseMapping do
  let(:warehouses) do
    [
      StoreMate::Warehouse.new(id: "wh_a", title: "Alpha", description: "x"),
      StoreMate::Warehouse.new(id: "wh_b", title: "Beta", description: "y"),
    ]
  end

  describe ".sync_from" do
    it "upserts a row per warehouse" do
      expect { WarehouseMapping.sync_from(warehouses) }.to change(WarehouseMapping, :count).by(2)
    end

    it "preserves an existing step assignment and refreshes the name" do
      step = create(:warehouse_step)
      WarehouseMapping.create!(storemate_warehouse_id: "wh_a", storemate_warehouse_name: "Old", warehouse_step: step)

      WarehouseMapping.sync_from(warehouses)

      mapping = WarehouseMapping.find_by(storemate_warehouse_id: "wh_a")
      expect(mapping.storemate_warehouse_name).to eq("Alpha")
      expect(mapping.warehouse_step).to eq(step)
    end
  end

  it "scopes unmapped rows" do
    create(:warehouse_mapping, warehouse_step: nil)
    create(:warehouse_mapping, warehouse_step: create(:warehouse_step))
    expect(WarehouseMapping.unmapped.count).to eq(1)
  end
end
