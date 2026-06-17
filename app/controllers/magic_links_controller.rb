class MagicLinksController < ApplicationController
  allow_unauthenticated_access only: %i[create sent show]

  # Request a magic link. Always responds neutrally (no account enumeration):
  # whether or not the credentials match, the customer is sent to the same page.
  def create
    email = params[:email].to_s.strip.downcase
    order_number = params[:order_number].to_s.strip

    if StoreMate.client.verify_credentials(order_number:, email:)
      token = MagicLinkToken.issue!(email:, order_number:)
      CustomerMailer.magic_link(email:, token: token.token).deliver_later
      Rails.logger.info("[magic_link] #{magic_link_verify_url(token: token.token)}") if Rails.env.development?
    end

    redirect_to magic_link_sent_path
  end

  def sent
    render inertia: "Auth/MagicLinkSent", props: {
      t: {
        title: t("auth.sent.title"),
        body: t("auth.sent.body"),
      },
    }
  end

  # Verify the link, consume the token, and start a session.
  def show
    token = MagicLinkToken.find_valid(params[:token])

    if token
      token.consume!
      customer = Customer.find_or_create_for_email!(token.email)
      start_new_session_for(customer)
      redirect_to root_path, notice: t("auth.signed_in")
    else
      redirect_to login_path, alert: t("auth.link_invalid")
    end
  end
end
