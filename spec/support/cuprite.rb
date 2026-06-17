require "capybara/cuprite"

Capybara.register_driver(:cuprite) do |app|
  Capybara::Cuprite::Driver.new(
    app,
    window_size: [1200, 900],
    headless: true,
    process_timeout: 30,
    timeout: 20,
    browser_options: { "no-sandbox" => nil, "disable-gpu" => nil },
  )
end

Capybara.default_driver = :cuprite
Capybara.javascript_driver = :cuprite
Capybara.default_max_wait_time = 10

RSpec.configure do |config|
  config.before(:each, type: :system) { driven_by :cuprite }
end
