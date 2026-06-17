require "rails_helper"

RSpec.describe "Customer portal", type: :system do
  before do
    step1 = create(:warehouse_step, position: 1, visual: "factory", title: { "de" => "In Produktion", "en" => "In Production" })
    step2 = create(:warehouse_step, position: 2, visual: "warehouse", title: { "de" => "Warenlager China", "en" => "China Warehouse" }, eta_text: { "de" => "~5 Tage", "en" => "~5 days" })
    create(:warehouse_step, position: 3, visual: "delivered", title: { "de" => "Geliefert", "en" => "Delivered" })
    WarehouseMapping.create!(storemate_warehouse_id: "wh_prod", warehouse_step: step1)
    WarehouseMapping.create!(storemate_warehouse_id: "wh_fnc", warehouse_step: step2)
  end

  def sign_in(email: "kunde@example.com", order: "SM-1001")
    token = MagicLinkToken.issue!(email:, order_number: order)
    visit "/auth/#{token.token}"
  end

  it "renders the animated order tracker" do
    sign_in
    expect(page).to have_content("Deine Bestellungen")

    click_link "Verfolgen", match: :first
    expect(page).to have_content("Deine Bestellung ist unterwegs!")
    expect(page).to have_content("Warenlager China")
    expect(page).to have_content("Erledigt") # the completed earlier step
  end

  it "chats with the concierge and gets a reply" do
    sign_in
    click_link "Support-Chat"
    fill_in "Schreib eine Nachricht…", with: "Wo ist meine Bestellung?"
    click_button "Senden"

    expect(page).to have_content("Wo ist meine Bestellung?")
    expect(page).to have_content("nicht konfiguriert") # graceful stub (no API key in test)
  end

  it "locks an archived conversation" do
    sign_in
    click_link "Support-Chat"
    conversation = Conversation.last
    conversation.archive!

    visit "/conversations/#{conversation.id}"
    expect(page).to have_content("nur Lesen")
    expect(page).to have_no_button("Senden")
  end

  it "switches the interface language to English" do
    sign_in
    expect(page).to have_content("Deine Bestellungen")

    click_link "EN"
    expect(page).to have_content("Your orders")
  end
end
