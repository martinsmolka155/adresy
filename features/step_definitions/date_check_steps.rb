#encoding: utf-8
#language: cs

When /^dnešek (je|není) po datu "([^"]*)"$/ do |ano_ne, nazev_metody|
  if ano_ne == 'je'
    assert Aplikace.send(nazev_metody) <= Date.today
  else
    assert Date.today < Aplikace.send(nazev_metody)
  end
end

When /^(?:(je|není) )?datum pro dnešek (?:(je|není) )?po datu "([^"]*)"$/ do |ano_ne1, ano_ne2, nazev_metody|
  if ano_ne1.blank?
    je_po_datu = (ano_ne2 == 'je')
  else
    je_po_datu = (ano_ne1 == 'je')
  end

  if je_po_datu
    unless Date.today > Aplikace.send(nazev_metody)
      puts("Nastavuji dnesek na  #{Aplikace.send(nazev_metody).to_date+1}")
      Date.stub!(:today).and_return((Aplikace.send(nazev_metody).to_date+1))
    end
    puts("JE PO DATU #{ Aplikace.send(nazev_metody)} => Dnesek nastaven na #{Date.today}")
  else
    unless Date.today < Aplikace.send(nazev_metody)
      puts("Nastavuji dnesek na  #{Aplikace.send(nazev_metody).to_date-1}")
      Date.stub!(:today).and_return((Aplikace.send(nazev_metody).to_date-1))
    end
    puts("NENI PO DATU #{ Aplikace.send(nazev_metody)} => Dnesek nastaven na #{Date.today}")
  end
end