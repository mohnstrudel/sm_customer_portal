module Admin
  class WarehousesController < BaseController
    def index
      render inertia: "Admin/Warehouses/Index", props: {
        warehouses: WarehouseMapping.by_name.map { |mapping| warehouse_json(mapping) },
        steps: WarehouseStep.ordered.map { |step| { id: step.id, title: step_label(step) } },
        sync_path: sync_admin_warehouses_path,
        unmapped_count: WarehouseMapping.unmapped.count,
      }
    end

    def sync
      WarehouseMapping.sync_from(StoreMate.client.warehouses)
      redirect_to admin_warehouses_path, notice: "Warehouses synchronisiert."
    end

    private

    def warehouse_json(mapping)
      {
        id: mapping.id,
        warehouse_id: mapping.storemate_warehouse_id,
        name: mapping.storemate_warehouse_name,
        step_id: mapping.warehouse_step_id,
        synced_at: mapping.synced_at&.iso8601,
        update_path: admin_mapping_path(mapping),
      }
    end

    def step_label(step)
      step.title_de.presence || step.title || "Schritt ##{step.id}"
    end
  end
end
