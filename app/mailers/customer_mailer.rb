class CustomerMailer < ApplicationMailer
  def magic_link(email:, token:)
    @url = magic_link_verify_url(token:)
    mail(to: email, subject: t("customer_mailer.magic_link.subject"))
  end
end
