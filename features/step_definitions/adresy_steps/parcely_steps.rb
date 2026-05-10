#encoding: utf-8
#language: cs
# Created by: mlcoch  at 2013-04-30 8:46

def parcelni_tabulka_id
  @parcelni_tabulka_id||="parcela_nem"
end

def locator_pro_pole_parcel(label)
  case label
    when "Číslo kat. ú."
      locator =parcelni_tabulka_id+"_katastralni_uzemi"
    when "Číslo parcely"
      locator =parcelni_tabulka_id+"_parcela"
    when "kod"
      locator =parcelni_tabulka_id+"_kod"
    else
      raise "neznámý label"
  end
  locator
end

When(/^bych měl vidět (\d+) (?:nabídek|nabídku|nabídky) našeptávání parcel$/) do |pocet|
  #step "ukaž mi stránku"
  with_scope(".ausu_suggestions_box_parcela[style*=\"display: block\"] ul", :css_class) do
    #puts( (page.all("li").collect {|li| li.text}).join("\n:: "))
    #using_wait_time 5 do
    page.all("li").size.should be_eql(pocet.to_i), " Ocekavano #{pocet} polozek, je jich ale #{page.all("li").size}!"  #" #{ (page.all("li").collect {|li| li.text}).join(":: ")}"
    #end
  end
end

When(/^poslední nabídka parcel by (ne)?měla být "([^"]*)"$/) do |nema, text|
  # puts("(ne)?měla [#{nema ? "true" : "false"}]=> #{nema.to_yaml}")
  with_scope(".ausu_suggestions_box_parcela[style*=\"display: block\"] ul li:last-child", :css_class) do
    if nema.blank?
      page.should have_content(text)
    else
      page.should_not have_content(text)
    end
  end
end

When(/^kliknu na nabídku parcel "([^"]*)"$/) do |text_nabidky|
  with_scope(".ausu_suggestions_box_parcela[style*=\"display: block\"] ul", :css_class) do
    page.should have_content(text_nabidky)
    find("li", :text => text_nabidky).click
  end
end

When(/^se mi do par. pole "([^"]*)" zapíše "([^"]*)"$/) do |pole, text|
  step "je v par. poli \"#{pole}\" text \"#{text}\""
end

When(/^je v par. poli "([^"]*)" text "([^"]*)"$/) do |pole, text|
  page.should have_field(locator_pro_pole_parcel(pole))
  #puts("V poli #{locator_pro_pole_parcel(pole)} je místo \"#{text}\" jen \"#{page.find_field(locator_pro_pole_parcel(pole)).value}\"")
  page.should have_field(locator_pro_pole_parcel(pole), :with => text)
end

When /^zapíšu do par. položky "([^"]*)" text "([^"]*)"$/ do |polozka, text|
  #fill_in(polozka, :with => text)
  fill_in(locator_pro_pole_parcel(polozka), :with => text)
end

When(/^kurzor se přesune na pole číslo parcely "([^"]*)"$/) do |polozka|
  focused_id=page.evaluate_script("document.activeElement.id")
  locator=locator_pro_pole_parcel(polozka)
  raise "Očekáváno, že aktivním prvkem bude #{locator}, ale je jím prvek #{focused_id}" if focused_id != locator
  #focused_element = page.driver.browser.switch_to.active_element
end

When(/^parcela (zčervená|zezelená)$/) do |barva|
  case barva
    when "zčervená"
      css_class="neuplna"
    when "zezelená"
      css_class="uplna"
  end
  page.should have_css("##{parcelni_tabulka_id}.#{css_class}")
end

When(/^pracuji s par. tabulkou "([^"]*)"$/) do |id_tabulky|
  @parcelni_tabulka_id=id_tabulky
end

When(/^kód parcely bude nastaven na "([^"]*)"$/) do |kod|
  #nelze pri hidden field:  page.should have_field(locator_pro_pole_parcel("kod"), :with => kod)
  #logger.debug("PAGE: #{page.body}")
  #nefunguje pro hidden, ted uz ne elem = page.find_by_id(locator_pro_pole_parcel("kod"))
  #taky ne: elem = page.find("\##{locator_pro_pole_parcel("kod")}")
  elem = page.find(:input, "\##{locator_pro_pole_parcel("kod")}", visible: false)
  elem.value.should eq kod
end
When(/^kliknu (.*)x na nabídku parcel "([^"]*)"$/) do |pocet, text_nabidky|
  pocet.to_i.times do
    step "kliknu na nabídku parcel \"#{text_nabidky}\""
  end
end
When(/^počkám na parcely (\d+) sekund.?$/) do |pocet|
  sleep pocet.to_i.second
end