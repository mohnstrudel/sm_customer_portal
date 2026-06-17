require "httparty"

module StoreMate
  # Talks to the real StoreMate API. Only the credential check is wired up for
  # Phase 1; orders/products/warehouses follow in Phase 2. The endpoint paths
  # are provisional and finalised against the real API.
  class HttpClient
    include HTTParty

    def initialize
      @base_uri = ENV.fetch("STOREMATE_API_URL", "")
      @token = ENV["STOREMATE_API_TOKEN"]
    end

    def verify_credentials(order_number:, email:)
      response = HTTParty.get(
        "#{@base_uri}/api/portal/orders/verify",
        query: { order_number:, email: },
        headers: auth_headers,
        timeout: 5,
      )
      response.success? && response.parsed_response.is_a?(Hash) && response.parsed_response["valid"] == true
    rescue HTTParty::Error, SocketError, Timeout::Error => e
      Rails.logger.warn("[StoreMate::HttpClient] verify_credentials failed: #{e.class}: #{e.message}")
      false
    end

    private

    def auth_headers
      { "Authorization" => "Bearer #{@token}", "Accept" => "application/json" }
    end
  end
end
