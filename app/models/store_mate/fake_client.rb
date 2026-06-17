module StoreMate
  # Seed-data source for local development and specs, so the portal runs with no
  # external dependency. Warehouses deliberately include a non-physical
  # "In Production" plus several "China: …" warehouses, so Phase 3's N→1
  # warehouse→step mapping has something real to fold together.
  class FakeClient
    CREDENTIALS = {
      "kunde@example.com" => %w[SM-1001 SM-1002],
      "test@handsomecake.com" => %w[SM-2001],
    }.freeze

    WAREHOUSES = [
      { id: "wh_prod", title: "In Production", description: "Wird in der Manufaktur gefertigt." },
      { id: "wh_fnc", title: "China: FNC Warehouse", description: "Sammellager FNC, China." },
      { id: "wh_wendy", title: "China: Wendy Warehouse", description: "Sammellager Wendy, China." },
      { id: "wh_other", title: "China: Other/Manufacturer", description: "Direkt beim Hersteller, China." },
      { id: "wh_berlin", title: "EU: Hub Berlin", description: "EU-Eingangslager Berlin." },
      { id: "wh_ofd", title: "Out for Delivery", description: "Beim Zusteller, unterwegs zu dir." },
      { id: "wh_done", title: "Delivered", description: "Zugestellt." },
    ].freeze

    PRODUCTS = {
      "prod_dragon" => {
        id: "prod_dragon",
        name: "Chocolate Dragon — Midnight Edition",
        image_url: nil,
        description: "Handgegossener Drache aus 70% Zartbitterschokolade.",
      },
      "prod_bear" => {
        id: "prod_bear",
        name: "Caramel Bear Figurine",
        image_url: nil,
        description: "Sammelfigur aus gesalzenem Karamell.",
      },
    }.freeze

    ORDERS = [
      { id: "SM-1001", email: "kunde@example.com", placed_days_ago: 9, warehouse_id: "wh_fnc",
        items: [{ product_id: "prod_dragon", variant: "Midnight", quantity: 1 }], total: "€129,00" },
      { id: "SM-1002", email: "kunde@example.com", placed_days_ago: 3, warehouse_id: "wh_prod",
        items: [{ product_id: "prod_bear", variant: "Salted", quantity: 2 }], total: "€78,00" },
      { id: "SM-2001", email: "test@handsomecake.com", placed_days_ago: 20, warehouse_id: "wh_ofd",
        items: [{ product_id: "prod_dragon", variant: "Classic", quantity: 1 }], total: "€119,00" },
    ].freeze

    def verify_credentials(order_number:, email:)
      CREDENTIALS.fetch(normalize(email), []).include?(order_number.to_s.strip)
    end

    def warehouses
      WAREHOUSES.map { |attrs| Warehouse.new(**attrs) }
    end

    def orders_for(email:)
      ORDERS.select { |o| o[:email] == normalize(email) }.map { |raw| build_order(raw) }
    end

    # Latest orders across all customers — for the admin "live customer preview".
    def recent_orders(limit: 3)
      ORDERS.sort_by { |o| o[:placed_days_ago] }.first(limit).map { |raw| build_order(raw) }
    end

    # Email-scoped on purpose: never returns another customer's order.
    def order(id:, email:)
      raw = ORDERS.find { |o| o[:id] == id.to_s.strip && o[:email] == normalize(email) }
      raw && build_order(raw)
    end

    def product(id:)
      attrs = PRODUCTS[id.to_s]
      attrs && Product.new(**attrs)
    end

    private

    def normalize(email)
      email.to_s.strip.downcase
    end

    def build_order(raw)
      warehouse_attrs = WAREHOUSES.find { |w| w[:id] == raw[:warehouse_id] }

      Order.new(
        id: raw[:id],
        number: raw[:id],
        email: raw[:email],
        placed_at: raw[:placed_days_ago].days.ago,
        current_warehouse: Warehouse.new(**warehouse_attrs),
        items: raw[:items].map { |item| build_line_item(item) },
        total: raw[:total],
      )
    end

    def build_line_item(item)
      product = PRODUCTS[item[:product_id]]
      LineItem.new(
        product_id: item[:product_id],
        name: product[:name],
        variant: item[:variant],
        quantity: item[:quantity],
      )
    end
  end
end
