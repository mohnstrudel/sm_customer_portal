class SupportEmailsController < ApplicationController
  def new
    render inertia: "Support/Email", props: {
      orders: StoreMate.client.orders_for(email: current_customer.email).map(&:id),
      create_path: support_email_path,
      t: email_labels,
    }
  end

  def create
    body = params[:message].to_s.strip
    return redirect_to new_support_email_path, alert: t("support_email.blank") if body.blank?

    SupportMailer.contact(
      customer_email: current_customer.email,
      subject: params[:subject].to_s.strip,
      order_ref: params[:order_ref].to_s.strip,
      body:,
    ).deliver_later

    redirect_to new_support_email_path, notice: t("support_email.sent")
  end

  private

  def email_labels
    {
      title: t("support_email.title"),
      subtitle: t("support_email.subtitle"),
      subject: t("support_email.subject"),
      order: t("support_email.order"),
      order_none: t("support_email.order_none"),
      message: t("support_email.message"),
      send: t("support_email.send"),
    }
  end
end
