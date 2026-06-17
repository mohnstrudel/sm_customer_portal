# Idempotent dev/demo seeds: an admin user, the customer-facing tracking steps,
# and a warehouse→step mapping aligned with StoreMate::FakeClient so the tracker
# works out of the box.

admin = AdminUser.find_or_initialize_by(email: "admin@handsomecake.com")
if admin.new_record?
  admin.password = "chocolate"
  admin.save!
  puts "Created admin user: admin@handsomecake.com / chocolate"
end

STEPS = [
  { position: 1, visual: "factory",
    title: { de: "In Produktion", en: "In Production" },
    desc: { de: "Deine Sammelfigur wird in der Manufaktur gegossen.", en: "Your collectible is being cast at the manufactory." },
    eta: { de: "~10–20 Tage", en: "~10–20 days" } },
  { position: 2, visual: "warehouse",
    title: { de: "Warenlager China", en: "China Warehouse" },
    desc: { de: "Angekommen im Sammellager in China.", en: "Arrived at our consolidation warehouse in China." },
    eta: { de: "~5–10 Tage", en: "~5–10 days" } },
  { position: 3, visual: "warehouse",
    title: { de: "EU-Lager", en: "EU Warehouse" },
    desc: { de: "Im EU-Eingangslager, bereit für den Versand.", en: "At the EU hub, ready to ship." },
    eta: { de: "~2–4 Tage", en: "~2–4 days" } },
  { position: 4, visual: "out_for_delivery",
    title: { de: "Unterwegs zu dir", en: "Out for Delivery" },
    desc: { de: "Beim Zusteller – fast bei dir!", en: "With the carrier — almost there!" },
    eta: { de: "~1–2 Tage", en: "~1–2 days" } },
  { position: 5, visual: "delivered",
    title: { de: "Geliefert", en: "Delivered" },
    desc: { de: "Zugestellt. Guten Appetit! 🍫", en: "Delivered. Enjoy! 🍫" },
    eta: { de: "", en: "" } },
].freeze

steps_by_position = {}
STEPS.each do |data|
  step = WarehouseStep.find_or_initialize_by(position: data[:position])
  step.visual = data[:visual]
  step.title_de = data[:title][:de]
  step.title_en = data[:title][:en]
  step.description_de = data[:desc][:de]
  step.description_en = data[:desc][:en]
  step.eta_text_de = data[:eta][:de]
  step.eta_text_en = data[:eta][:en]
  step.save!
  steps_by_position[data[:position]] = step
end
puts "Seeded #{WarehouseStep.count} warehouse steps."

WarehouseMapping.sync_from(StoreMate.client.warehouses)

WAREHOUSE_TO_STEP = {
  "wh_prod" => 1,
  "wh_fnc" => 2,
  "wh_wendy" => 2,
  "wh_other" => 2,
  "wh_berlin" => 3,
  "wh_ofd" => 4,
  "wh_done" => 5,
}.freeze

WAREHOUSE_TO_STEP.each do |warehouse_id, position|
  mapping = WarehouseMapping.find_by(storemate_warehouse_id: warehouse_id)
  mapping&.update!(warehouse_step: steps_by_position[position])
end
puts "Mapped #{WarehouseMapping.where.not(warehouse_step_id: nil).count}/#{WarehouseMapping.count} warehouses."
