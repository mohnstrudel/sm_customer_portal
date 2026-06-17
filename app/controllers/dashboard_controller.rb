class DashboardController < ApplicationController
  def index
    resolver = Tracking::Resolver.new
    orders = StoreMate.client.orders_for(email: current_customer.email)

    render inertia: "Dashboard/Index", props: {
      orders: orders.map { |order| Tracking::OrderView.call(order, resolver:) },
      t: {
        title: t("dashboard.title"),
        subtitle: t("dashboard.subtitle"),
        track: t("dashboard.track"),
        empty: t("dashboard.empty"),
      },
    }
  end
end
