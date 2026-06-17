require "digest"

# A server-side, revocable customer session. The raw token lives only in the
# signed cookie; we store its digest. A 6-month window slides forward on every
# authenticated request, so active customers stay logged in and inactive ones
# expire.
class Session < ApplicationRecord
  belongs_to :customer

  SLIDE_WINDOW = 6.months

  attr_reader :token

  def self.start!(customer:, user_agent: nil, ip: nil)
    raw = SecureRandom.urlsafe_base64(32)
    record = create!(
      customer:,
      token_digest: digest_for(raw),
      user_agent:,
      ip:,
      last_seen_at: Time.current,
      expires_at: SLIDE_WINDOW.from_now,
    )
    record.instance_variable_set(:@token, raw)
    record
  end

  def self.find_active(raw)
    return nil if raw.blank?

    where(token_digest: digest_for(raw))
      .where(expires_at: Time.current..)
      .first
  end

  def self.digest_for(raw)
    Digest::SHA256.hexdigest(raw.to_s)
  end

  def slide!
    update_columns(last_seen_at: Time.current, expires_at: SLIDE_WINDOW.from_now)
  end
end
