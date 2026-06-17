require "httparty"

module StoreMate
  # Talks to the real StoreMate API (server-side; the API token never reaches the
  # browser). Endpoint paths are provisional and finalised against the real API;
  # the FakeClient stands in for local development. Reads return the same value
  # objects as FakeClient so callers don't care which source is active.
  class HttpClient
    def initialize
      @base_uri = ENV.fetch("STOREMATE_API_URL", "")
      @token = ENV["STOREMATE_API_TOKEN"]
    end

    def verify_credentials(order_number:, email:)
      body = get("/api/portal/orders/verify", order_number:, email:)
      body.is_a?(Hash) && body["valid"] == true
    end

    def warehouses
      Array(get("/api/portal/warehouses")).map { |w| build_warehouse(w) }
    end

    def orders_for(email:)
      Array(get("/api/portal/orders", email:)).map { |o| build_order(o) }
    end

    def order(id:, email:)
      body = get("/api/portal/orders/#{id}", email:)
      body.is_a?(Hash) ? build_order(body) : nil
    end

    def recent_orders(limit: 3)
      Array(get("/api/portal/orders/recent", limit:)).map { |o| build_order(o) }
    end

    def product(id:)
      body = get("/api/portal/products/#{id}")
      body.is_a?(Hash) ? build_product(body) : nil
    end

    private

    def get(path, **query)
      response = HTTParty.get(
        "#{@base_uri}#{path}",
        query:,
        headers: { "Authorization" => "Bearer #{@token}", "Accept" => "application/json" },
        timeout: 5,
      )
      return nil unless response.success?

      response.parsed_response
    rescue HTTParty::Error, SocketError, Timeout::Error => e
      Rails.logger.warn("[StoreMate::HttpClient] GET #{path} failed: #{e.class}: #{e.message}")
      nil
    end

    def build_warehouse(attrs)
      Warehouse.new(id: attrs["id"], title: attrs["title"], description: attrs["description"])
    end

    def build_product(attrs)
      Product.new(
        id: attrs["id"],
        name: attrs["name"],
        image_url: attrs["image_url"],
        description: attrs["description"],
      )
    end

    def build_order(attrs)
      wh = attrs["current_warehouse"] || {}
      Order.new(
        id: attrs["id"],
        number: attrs["number"] || attrs["id"],
        email: attrs["email"],
        placed_at: attrs["placed_at"] && Time.zone.parse(attrs["placed_at"].to_s),
        current_warehouse: build_warehouse(wh),
        items: Array(attrs["items"]).map { |i| build_line_item(i) },
        total: attrs["total"],
      )
    end

    def build_line_item(attrs)
      LineItem.new(
        product_id: attrs["product_id"],
        name: attrs["name"],
        variant: attrs["variant"],
        quantity: attrs["quantity"],
      )
    end
  end
end
