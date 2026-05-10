# encoding: utf-8
# Created by: mlcoch  at 2013-07-16 11:57

Cucumber::Rails::World.use_transactional_fixtures = false
#config for not use truncation ONLY DB transaction
DatabaseCleaner.strategy = :transaction

#and use tag @no-database-cleaner before scenario