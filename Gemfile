source "https://rubygems.org"

gem "rails", "~> 8.1.3"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.6"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[windows jruby]

# Background jobs + cache + scheduling (mirrors StoreMate)
gem "redis"
gem "sidekiq", "~> 8.0"
gem "sidekiq-cron"

# Auth
gem "bcrypt", "~> 3.1"

# Frontend: Vite + Inertia + React, Slim for the thin layout
gem "vite_rails"
gem "inertia_rails"
gem "slim-rails"
gem "js_from_routes", "~> 4.0"

# Abuse protection on login / lookup endpoints
gem "rack-attack"

# Outbound HTTP to the StoreMate API
gem "httparty"

# Claude support bot
gem "anthropic"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "faker"
  gem "dotenv-rails"
  gem "standard", require: false
  gem "rubocop-rspec", require: false
end

group :development do
  gem "web-console"
  gem "letter_opener"
end

group :test do
  gem "capybara"
  gem "cuprite"
  gem "shoulda-matchers"
end
