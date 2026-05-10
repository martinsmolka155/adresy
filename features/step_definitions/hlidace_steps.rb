#encoding: utf-8

Pak /^hlidač bude hotový$/ do
    find(:xpath, "//*[@id='hlidace']//tr[@class='hlidac_hotovo']") #samotný test na OK stav
end


Pak /^neplatí "([^"]*)"$/  do |krok|
    step krok
end


A /^hlidač by měl být po termínu$/ do
  find(:xpath, "//*[@id='hlidace']//tr[@class='hlidac_po_terminu']")
end