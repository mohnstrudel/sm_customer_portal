class OrdersController < ApplicationController
  def show
    order = StoreMate.client.order(id: params[:id], email: current_customer.email)
    return redirect_to root_path, alert: t("orders.not_found") unless order

    render inertia: "Orders/Show", props: {
      order: Tracking::OrderView.call(order),
      back_path: root_path,
      t: order_labels,
    }
  end

  private

  def order_labels
    {
      back: t("orders.back"),
      title: t("orders.title"),
      order_label: t("orders.order_label"),
      route: t("orders.route"),
      eta: t("orders.eta"),
      done: t("orders.done"),
      updating: t("tracking.updating"),
      items: t("orders.items"),
      qty: t("orders.qty"),
      total: t("orders.total"),
      mascot_note: t("orders.mascot_note"),
    }
  end
end
