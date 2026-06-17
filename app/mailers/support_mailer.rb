class SupportMailer < ApplicationMailer
  def contact(customer_email:, subject:, order_ref:, body:)
    @customer_email = customer_email
    @order_ref = order_ref.presence
    @body = body

    mail(
      to: ENV.fetch("SUPPORT_EMAIL", "support@handsomecake.com"),
      reply_to: customer_email,
      subject: "[Support] #{subject.presence || 'Kundenanfrage'}",
    )
  end
end
