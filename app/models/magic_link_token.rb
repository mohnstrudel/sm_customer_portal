require "digest"

# A single-use, short-lived token emailed to a customer to log in.
# Only the SHA256 digest of the token is stored; the raw token lives only in
# the email link and on the in-memory record returned by `issue!`.
class MagicLinkToken < ApplicationRecord
  belongs_to :customer, optional: true

  TTL = 15.minutes

  attr_reader :token

  def self.issue!(email:, order_number:)
    raw = SecureRandom.urlsafe_base64(32)
    record = create!(
      email: email.to_s.strip.downcase,
      order_number: order_number.to_s.strip,
      token_digest: digest_for(raw),
      expires_at: TTL.from_now,
    )
    record.instance_variable_set(:@token, raw)
    record
  end

  def self.find_valid(raw)
    return nil if raw.blank?

    where(token_digest: digest_for(raw), consumed_at: nil)
      .where(expires_at: Time.current..)
      .first
  end

  def self.digest_for(raw)
    Digest::SHA256.hexdigest(raw.to_s)
  end

  def consume!
    update!(consumed_at: Time.current)
  end
end
