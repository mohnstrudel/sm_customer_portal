module Tracking
  # Turns a StoreMate order's current warehouse into a customer-facing journey:
  # the ordered list of steps, each marked done / active / upcoming. If the
  # order's warehouse has no mapping yet, the journey is flagged `unmapped` and
  # the UI shows a neutral fallback instead of erroring.
  class Resolver
    Step = Data.define(:id, :title, :description, :eta, :visual, :position, :state)
    Journey = Data.define(:steps, :unmapped)

    def initialize(steps: WarehouseStep.ordered.to_a, mappings: default_mappings)
      @steps = steps
      @mappings = mappings
    end

    def journey_for(order)
      active_position = active_position_for(order&.current_warehouse)
      Journey.new(steps: build_steps(active_position), unmapped: active_position.nil?)
    end

    def self.default_mappings
      WarehouseMapping.where.not(warehouse_step_id: nil).index_by(&:storemate_warehouse_id)
    end

    private

    def default_mappings
      self.class.default_mappings
    end

    def active_position_for(warehouse)
      return nil unless warehouse

      @mappings[warehouse.id]&.warehouse_step&.position
    end

    def build_steps(active_position)
      @steps.map do |step|
        Step.new(
          id: step.id,
          title: step.title,
          description: step.description,
          eta: step.eta_text,
          visual: step.visual,
          position: step.position,
          state: state_for(step.position, active_position),
        )
      end
    end

    def state_for(position, active_position)
      return :upcoming if active_position.nil?
      return :done if position < active_position
      return :active if position == active_position

      :upcoming
    end
  end
end
