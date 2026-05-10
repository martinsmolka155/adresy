# encoding: utf-8
# Created by: mlcoch  at 2013-01-11 11:27
#presunuto do env.rb: ENV["RAILS_ENV"] = 'test_ro'
#abych mohl pouzivat Mock a Stub z RSpec
require 'cucumber/rspec/doubles'

def logger
  Rails.logger
end