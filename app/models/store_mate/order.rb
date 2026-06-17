module StoreMate
  # A customer order as the portal sees it. `current_warehouse` is the order's
  # live location (= its status); Phase 3 maps it to a customer-facing step.
  Order = Data.define(:id, :number, :email, :placed_at, :current_warehouse, :items, :total)
end
