require "anthropic"

module Support
  # The customer-facing support concierge. Voice comes from config/support_bot/tone.md;
  # the customer's own orders (resolved to their customer-facing step) are injected
  # into the system prompt so the bot answers "where is my order?" accurately and
  # is inherently scoped — it only ever sees the signed-in customer's orders.
  # Degrades gracefully to a stub when no ANTHROPIC_API_KEY is configured.
  class Bot
    MAX_TOKENS = 1024

    def self.reply(conversation:, customer:)
      new(conversation, customer).reply
    end

    def initialize(conversation, customer)
      @conversation = conversation
      @customer = customer
    end

    def reply
      return stub_reply unless configured?

      response = client.messages.create(
        model: model,
        max_tokens: MAX_TOKENS,
        system: system_prompt,
        messages: history,
      )
      extract_text(response).presence || stub_reply
    rescue => e
      Rails.logger.warn("[Support::Bot] #{e.class}: #{e.message}")
      stub_reply
    end

    private

    def configured?
      ENV["ANTHROPIC_API_KEY"].present?
    end

    def client
      @client ||= Anthropic::Client.new(api_key: ENV["ANTHROPIC_API_KEY"])
    end

    def model
      ENV.fetch("SUPPORT_BOT_MODEL", "claude-haiku-4-5")
    end

    def extract_text(response)
      Array(response.content)
        .select { |block| block.respond_to?(:text) && block.type.to_s == "text" }
        .map(&:text)
        .join("\n")
        .strip
    end

    def system_prompt
      [tone, order_context, language_rule].compact_blank.join("\n\n")
    end

    def tone
      path = Rails.root.join("config/support_bot/tone.md")
      File.exist?(path) ? File.read(path) : "Du bist der freundliche Support-Concierge von Handsome Cake."
    end

    def language_rule
      "Antworte auf Deutsch, es sei denn, der Kunde schreibt auf Englisch. " \
        "Halte dich kurz, warm und hilfsbereit."
    end

    def order_context
      orders = StoreMate.client.orders_for(email: @customer.email)
      return "Der Kunde hat aktuell keine Bestellungen." if orders.empty?

      resolver = Tracking::Resolver.new
      lines = orders.map do |order|
        active = resolver.journey_for(order).steps.find { |step| step.state == :active }
        status = active&.title || "in Bearbeitung"
        eta = active&.eta ? ", voraussichtlich #{active.eta}" : ""
        "- Bestellung #{order.id} (#{order.items.map(&:name).join(", ")}): Status „#{status}“#{eta}."
      end

      "Aktuelle Bestellungen dieses Kunden (nur über diese darfst du Auskunft geben):\n#{lines.join("\n")}"
    end

    def history
      @conversation.messages.order(:created_at).map { |message| { role: message.role, content: message.content } }
    end

    def stub_reply
      "Unser Support-Assistent ist hier gerade nicht konfiguriert (kein ANTHROPIC_API_KEY). " \
        "Sobald er aktiv ist, helfe ich dir gern weiter! 🍫"
    end
  end
end
