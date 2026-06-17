module StoreMate
  # Read-through Redis cache around a StoreMate source client. Keeps the portal
  # fast and shields StoreMate from load. Auth checks are never cached.
  class Cached
    ORDERS_TTL = 2.minutes
    WAREHOUSES_TTL = 1.hour
    PRODUCT_TTL = 1.hour

    def initialize(source)
      @source = source
    end

    def verify_credentials(order_number:, email:)
      @source.verify_credentials(order_number:, email:)
    end

    def orders_for(email:)
      Rails.cache.fetch("store_mate/orders_for/#{normalize(email)}", expires_in: ORDERS_TTL) do
        @source.orders_for(email:)
      end
    end

    def order(id:, email:)
      Rails.cache.fetch("store_mate/order/#{normalize(email)}/#{id}", expires_in: ORDERS_TTL) do
        @source.order(id:, email:)
      end
    end

    def recent_orders(limit: 3)
      Rails.cache.fetch("store_mate/recent_orders/#{limit}", expires_in: ORDERS_TTL) do
        @source.recent_orders(limit:)
      end
    end

    def warehouses
      Rails.cache.fetch("store_mate/warehouses", expires_in: WAREHOUSES_TTL) do
        @source.warehouses
      end
    end

    def product(id:)
      Rails.cache.fetch("store_mate/product/#{id}", expires_in: PRODUCT_TTL) do
        @source.product(id:)
      end
    end

    private

    def normalize(email)
      email.to_s.strip.downcase
    end
  end
end
