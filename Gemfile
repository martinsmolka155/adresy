source "https://rubygems.org"

ruby "3.3.5"

gem "rails", "~> 8.0.0"

gem "mysql2", "~> 0.5"
gem "puma", ">= 6.0"

# Asset pipeline (sprockets-based, preserves existing CSS/JS)
gem "sprockets-rails"
gem "jquery-rails"

# XML parsing (used in Aktualizace, XsdTest)
gem "ox", "~> 2.14"

# ZIP files (used in Aktualizace)
gem "rubyzip", "~> 2.3"

# Pagination (used in zrusene_prvky)
gem "kaminari", "~> 1.2"

# Boot speed
gem "bootsnap", require: false

# Deployment
gem "kamal", require: false

# Reduces memory footprint of timezone data
gem "tzinfo-data", platforms: %i[windows jruby]

# Error reporting
gem "sentry-ruby"
gem "sentry-rails"

group :development, :test do
  gem "debug", platforms: %i[mri windows], require: "debug/prelude"
  gem "brakeman", require: false
  gem "rubocop-rails-omakase", require: false
end

group :development do
  gem "web-console"
  gem "annotaterb"
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "rspec-rails", "~> 7.0"
  gem "factory_bot_rails"
  gem "simplecov", require: false
  gem "database_cleaner-active_record"
end
