# encoding: utf-8
# Created by: mlcoch  at 2013-02-14 15:33
#tady by mely být všechny kouzla, která nějak reagují na použití tagů v Cucumberu

#pokud dám před scénář tag @pause, tak se po každém kroku zastaví a čeká na stisk klávesy
#ideální pro použití se Seleniem
#
#   @pause
#   @selenium
#   Scénář: Test krokování
#       Pak krok1 # a pauza
#       Pak krok2 # a pauza


AfterStep('@pause') do
  print "Press Return to continue"
  step "čekej na stisk klávesy"
end

Around('@no_cache_selenium') do |scenario, block|
  Capybara.current_driver = :selenium_nocache_firefox
  block.call
  Capybara.use_default_driver # switch back to default driver
end

#Databazova strategie mazání/transakce podle tagu @selenium je v souboru selenium_setup