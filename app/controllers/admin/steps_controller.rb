module Admin
  class StepsController < BaseController
    def index
      render inertia: "Admin/Steps/Index", props: {
        steps: WarehouseStep.ordered.map { |step| index_json(step) },
        new_path: new_admin_step_path,
      }
    end

    def new
      render inertia: "Admin/Steps/New", props: form_props(WarehouseStep.new(position: next_position))
    end

    def create
      step = WarehouseStep.new(step_params)
      if step.save
        redirect_to admin_steps_path, notice: "Schritt erstellt."
      else
        redirect_to new_admin_step_path, alert: step.errors.full_messages.to_sentence
      end
    end

    def edit
      render inertia: "Admin/Steps/Edit", props: form_props(WarehouseStep.find(params[:id]))
    end

    def update
      step = WarehouseStep.find(params[:id])
      if step.update(step_params)
        redirect_to admin_steps_path, notice: "Schritt aktualisiert."
      else
        redirect_to edit_admin_step_path(step), alert: step.errors.full_messages.to_sentence
      end
    end

    def destroy
      WarehouseStep.find(params[:id]).destroy
      redirect_to admin_steps_path, notice: "Schritt gelöscht."
    end

    private

    def step_params
      params.permit(
        :title_de, :title_en,
        :description_de, :description_en,
        :eta_text_de, :eta_text_en,
        :position, :visual,
      )
    end

    def next_position
      (WarehouseStep.maximum(:position) || 0) + 1
    end

    def index_json(step)
      {
        id: step.id,
        position: step.position,
        visual: step.visual,
        title: step.title_de.presence || step.title,
        edit_path: edit_admin_step_path(step),
        delete_path: admin_step_path(step),
      }
    end

    def form_props(step)
      {
        visuals: WarehouseStep::VISUALS,
        create_path: admin_steps_path,
        update_path: step.persisted? ? admin_step_path(step) : nil,
        step: {
          id: step.id,
          title_de: step.title_de,
          title_en: step.title_en,
          description_de: step.description_de,
          description_en: step.description_en,
          eta_text_de: step.eta_text_de,
          eta_text_en: step.eta_text_en,
          position: step.position,
          visual: step.visual,
        },
      }
    end
  end
end
