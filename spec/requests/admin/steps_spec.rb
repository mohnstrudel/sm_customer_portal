require "rails_helper"

RSpec.describe "Admin steps", type: :request do
  it "requires admin authentication" do
    get admin_steps_path
    expect(response).to redirect_to(admin_login_path)
  end

  context "when signed in" do
    before do
      admin = AdminUser.create!(email: "admin@example.com", password: "secret123")
      post admin_login_path, params: { email: admin.email, password: "secret123" }
    end

    it "creates a step with localized fields" do
      expect do
        post admin_steps_path, params: {
          title_de: "In Produktion", title_en: "In Production", position: 1, visual: "factory",
        }
      end.to change(WarehouseStep, :count).by(1)

      step = WarehouseStep.order(:created_at).last
      expect(step.title_de).to eq("In Produktion")
      expect(step.title_en).to eq("In Production")
      expect(step.visual).to eq("factory")
    end
  end
end
