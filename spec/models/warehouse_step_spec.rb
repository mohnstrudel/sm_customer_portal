require "rails_helper"

RSpec.describe WarehouseStep do
  describe "localized attributes" do
    let(:step) do
      WarehouseStep.new(position: 1, visual: "warehouse",
                        title: { "de" => "Warenlager China", "en" => "China Warehouse" })
    end

    it "returns the value for the current locale" do
      I18n.with_locale(:de) { expect(step.title).to eq("Warenlager China") }
      I18n.with_locale(:en) { expect(step.title).to eq("China Warehouse") }
    end

    it "falls back to German when the locale value is missing" do
      step.title = { "de" => "Nur DE" }
      I18n.with_locale(:en) { expect(step.title).to eq("Nur DE") }
    end

    it "exposes per-locale read/write accessors" do
      step.title_en = "Changed"
      expect(step.title_en).to eq("Changed")
      expect(step.title_de).to eq("Warenlager China")
    end
  end

  it "orders by position" do
    second = create(:warehouse_step, position: 2)
    first = create(:warehouse_step, position: 1)
    expect(WarehouseStep.ordered.to_a).to eq([first, second])
  end

  it "rejects an unknown visual" do
    expect(build(:warehouse_step, visual: "nope")).not_to be_valid
  end

  it "requires at least one title locale" do
    expect(build(:warehouse_step, title: {})).not_to be_valid
  end
end
