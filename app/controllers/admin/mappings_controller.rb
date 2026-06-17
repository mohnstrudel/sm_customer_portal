module Admin
  class MappingsController < BaseController
    def update
      mapping = WarehouseMapping.find(params[:id])
      mapping.update!(warehouse_step_id: params[:warehouse_step_id].presence)
      redirect_to admin_warehouses_path
    end
  end
end
