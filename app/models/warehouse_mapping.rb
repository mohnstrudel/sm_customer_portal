# Maps one StoreMate warehouse to a customer-facing WarehouseStep. Synced from
# the StoreMate API; newly-discovered warehouses arrive unmapped until an admin
# assigns a step.
class WarehouseMapping < ApplicationRecord
  belongs_to :warehouse_step, optional: true

  validates :storemate_warehouse_id, presence: true, uniqueness: true

  scope :unmapped, -> { where(warehouse_step_id: nil) }
  scope :by_name, -> { order(:storemate_warehouse_name) }

  # Upserts a mapping row for each StoreMate warehouse, preserving any existing
  # step assignment.
  def self.sync_from(warehouses)
    warehouses.each do |warehouse|
      mapping = find_or_initialize_by(storemate_warehouse_id: warehouse.id)
      mapping.storemate_warehouse_name = warehouse.title
      mapping.synced_at = Time.current
      mapping.save!
    end
  end

  def mapped?
    warehouse_step_id.present?
  end
end
