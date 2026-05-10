namespace :adresy do
  desc "Aktualizace adres denne"
  task(:aktualizace => :environment) do
    p "Aktualizace adres denne"
    Aktualizace.aktualizuj
  end
end
