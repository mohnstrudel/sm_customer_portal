module Admin
  # Live customer preview: the latest orders rendered exactly as a customer
  # sees them, so staff can sanity-check the warehouse→step mapping.
  class DashboardController < BaseController
    def index
      resolver = Tracking::Resolver.new
      orders = StoreMate.client.recent_orders(limit: 3)

      render inertia: "Admin/Dashboard/Index", props: {
        orders: orders.map { |order| Tracking::OrderView.call(order, resolver:) },
      }
    end
  end
end
