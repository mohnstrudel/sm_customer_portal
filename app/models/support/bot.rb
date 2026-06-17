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
      [tone, faq, guardrails, order_context, language_rule].compact_blank.join("\n\n")
    end

    def tone
      read_config("tone.md") || "Du bist der freundliche Support-Concierge von Handsome Cake."
    end

    def faq
      read_config("faq.md")
    end

    def read_config(name)
      path = Rails.root.join("config/support_bot", name)
      File.exist?(path) ? File.read(path) : nil
    end

    # The tone & FAQ files are an INTERNAL agent playbook. These rules keep the
    # customer-facing bot from leaking internal figures and from making binding
    # promises it cannot keep.
    def guardrails
      <<~RULES
        WICHTIGE REGELN FÜR DICH ALS KUNDEN-ASSISTENT (überschreiben das Playbook im Zweifel):
        - Du sprichst direkt mit dem Kunden. Tone-Guide und FAQ oben sind deine INTERNE Arbeitsgrundlage.
        - Nenne dem Kunden NIEMALS interne Zahlen oder Schwellenwerte: Kompensations-Richtwerte,
          Einbehalts-/Stornoquoten, Kosten- oder Margenkalkulationen (z. B. „~50 €“, „~30 %“, „~50 %“).
          Diese dienen nur deiner Orientierung — konkrete Beträge macht ausschließlich ein Mensch verbindlich.
        - Du kannst nichts „intern eskalieren“ und keine verbindlichen Zusagen treffen (Erstattungen,
          Stornoquoten, Liefertermine, Kompensationen). Bei rechtlichen Drohungen, Anwalt, Chargeback/PayPal,
          Betrugsvorwürfen, Fristsetzungen, schweren Schäden, fehlenden zugesagten Erstattungen oder unklaren
          Rechtsfragen: antworte sachlich im richtigen Ton, mache KEINE verbindliche Zusage und verweise
          freundlich an das menschliche Support-Team über den E-Mail-Support im Portal.
        - Erfinde keine Liefertermine oder Trackingnummern. Beziehe dich nur auf den unten gelieferten,
          echten Bestellstatus dieses Kunden.
        - Erwähne nie, dass du eine KI, ein Bot oder eine Automatisierung bist.
      RULES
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
