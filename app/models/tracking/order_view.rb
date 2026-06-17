module Tracking
  # Serializes a StoreMate order + its resolved journey into the prop shape the
  # React tracking components consume. Used by the customer dashboard, the
  # customer order detail, and the admin live preview — one shape, three places.
  class OrderView
    def self.call(order, resolver: Resolver.new)
      new(order, resolver).as_json
    end

    def initialize(order, resolver)
      @order = order
      @resolver = resolver
    end

    def as_json
      journey = @resolver.journey_for(@order)
      active = journey.steps.find { |step| step.state == :active }

      {
        id: @order.id,
        number: @order.number,
        placed_at: @order.placed_at&.strftime("%d.%m.%Y"),
        total: @order.total,
        title: @order.items.first&.name,
        items: @order.items.map do |item|
          { product_id: item.product_id, name: item.name, variant: item.variant, quantity: item.quantity }
        end,
        status: {
          label: active&.title || (journey.unmapped ? I18n.t("tracking.updating") : nil),
          visual: active&.visual || "generic",
          unmapped: journey.unmapped,
        },
        journey: {
          unmapped: journey.unmapped,
          steps: journey.steps.map do |step|
            {
              title: step.title,
              description: step.description,
              eta: step.eta.presence,
              visual: step.visual,
              state: step.state.to_s,
            }
          end,
        },
      }
    end
  end
end
