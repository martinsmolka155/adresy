require 'rspec/core'
require 'simplecov'
SimpleCov.start 'rails' do
  add_filter '/spec/'
  add_filter '/config/'

  # Target groups for Phase 3 coverage goals
  add_group 'Controllers', 'app/controllers'
  add_group 'Core Models', [
    'app/models/adresa.rb',
    'app/models/parcela.rb',
    'app/models/typ.rb',
    'app/models/ruian.rb'
  ]

  # Coverage minimum applies only when FULL_COVERAGE_CHECK=1.
  # The 70% target is for the Controllers + Core Models groups specifically,
  # not the entire codebase (which includes large XML-processing models).
  if ENV['FULL_COVERAGE_CHECK'] == '1'
    minimum_coverage_by_file 60
  end
end

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end
  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end
  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.order = :random
end
