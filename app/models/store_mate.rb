# Boundary to the StoreMate API. The browser never talks to StoreMate directly;
# everything goes through this server-side client. `STOREMATE_API_MODE=fake`
# (the default) returns seed data so the portal runs locally with no external
# dependency; `live` talks to the real API.
module StoreMate
  class << self
    attr_writer :client

    def client
      @client ||= build_client
    end

    def reset_client!
      @client = nil
    end

    private

    def build_client
      source =
        if ENV.fetch("STOREMATE_API_MODE", "fake") == "live"
          HttpClient.new
        else
          FakeClient.new
        end

      Cached.new(source)
    end
  end
end
