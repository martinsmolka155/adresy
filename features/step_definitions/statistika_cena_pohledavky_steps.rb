#encoding: utf-8

Then /^bych (ne)?měl vidět sloupec "([^"]*)"$/ do |nemel, sloupec_popisek|
  case sloupec_popisek
    when "Poslední prodejní cena"
      cesta="//td[@class='postoupeni']//div[@id='sml_prodano_vlasnikem_za']"
    else
      cesta=="//td[@class='vubec_zadna_trida_k_nalezenipostoupeni']"
  end

  if nemel then
    page.should have_no_xpath(cesta)
  else
    page.should have_xpath(cesta)
  end


end

Then /^(?:bych neměl|neměl bych) vidět "([^"]*)"$/ do |value|
  page.should have_no_content(value)
end