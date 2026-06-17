FactoryBot.define do
  factory :warehouse_mapping do
    sequence(:storemate_warehouse_id) { |n| "wh_#{n}" }
    storemate_warehouse_name { "Warehouse" }
  end
end
