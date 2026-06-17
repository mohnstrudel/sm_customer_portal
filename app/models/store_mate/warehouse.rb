module StoreMate
  # A StoreMate warehouse — the raw "where is the order right now" value.
  # Non-physical stages like "In Production" are warehouses too.
  Warehouse = Data.define(:id, :title, :description)
end
