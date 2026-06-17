FactoryBot.define do
  factory :warehouse_step do
    sequence(:position) { |n| n }
    visual { "warehouse" }
    title { { "de" => "Schritt", "en" => "Step" } }
  end
end
