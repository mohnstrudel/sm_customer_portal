require "rails_helper"

RSpec.describe "Admin warehouses", type: :request do
  before do
    admin = AdminUser.create!(email: "admin@example.com", password: "secret123")
    post admin_login_path, params: { email: admin.email, password: "secret123" }
  end

  it "syncs warehouses from StoreMate" do
    expect { post sync_admin_warehouses_path }
      .to change(WarehouseMapping, :count).by(StoreMate.client.warehouses.size)
    expect(response).to redirect_to(admin_warehouses_path)
  end

  it "assigns a step to a warehouse mapping" do
    step = create(:warehouse_step)
    mapping = WarehouseMapping.create!(storemate_warehouse_id: "wh_x", storemate_warehouse_name: "X")

    patch admin_mapping_path(mapping), params: { warehouse_step_id: step.id }

    expect(mapping.reload.warehouse_step).to eq(step)
  end
end
