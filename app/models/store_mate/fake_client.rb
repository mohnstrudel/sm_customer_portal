module StoreMate
  # Seed-data client for local development and specs. Full order/warehouse data
  # arrives in Phase 2; for now it only answers the login credential check.
  class FakeClient
    CREDENTIALS = {
      "kunde@example.com" => %w[SM-1001 SM-1002],
      "test@handsomecake.com" => %w[SM-2001],
    }.freeze

    def verify_credentials(order_number:, email:)
      CREDENTIALS.fetch(email.to_s.strip.downcase, []).include?(order_number.to_s.strip)
    end
  end
end
