#encoding: utf-8
#language: cs
# Created by: mlcoch  at 2013-04-30 8:46

require 'minitest'

def adresni_tabulka_id
  @adresni_tabulka_id||="adresa_nem"
end

def locator_pro_pole(label)
  case label
    when "Obec"
      locator =adresni_tabulka_id+"_obec"
    when "Ulice"
      locator =adresni_tabulka_id+"_ulice"
    when "ČP/ČO"
      locator =adresni_tabulka_id+"_cisla"
    when "kod"
      locator =adresni_tabulka_id+"_kod"
    else
      raise "neznámý label"
  end
  locator
end

When(/^bych měl vidět (\d+) (?:nabídek|nabídku|nabídky) našeptávání$/) do |pocet|
  #step "ukaž mi stránku"
  with_scope(".ausu_suggestions_box[style*=\"display: block\"] ul", :css_class) do
    sleep 1
    #puts( (page.all("li").collect {|li| li.text}).join("\n:: "))
    #using_wait_time 5 do
      page.all("li").size.should be_eql(pocet.to_i), " Ocekavano #{pocet} polozek, je jich ale #{page.all("li").size}!"  #" #{ (page.all("li").collect {|li| li.text}).join(":: ")}"
    #end
  end
end

When(/^poslední nabídka by (ne)?měla být "([^"]*)"$/) do |nema, text|
  # puts("(ne)?měla [#{nema ? "true" : "false"}]=> #{nema.to_yaml}")
  sleep 1
  with_scope(".ausu_suggestions_box[style*=\"display: block\"] ul li:last-child", :css_class) do

    if nema.blank?
      page.should have_content(text)
    else
      page.should_not have_content(text)
    end
  end
end

When(/^kliknu na nabídku "([^"]*)"$/) do |text_nabidky|
  with_scope(".ausu_suggestions_box[style*=\"display: block\"] ul", :css_class) do
    page.should have_content(text_nabidky)
    find("li", :text => text_nabidky).click
  end
end

When(/^se mi do adr. pole "([^"]*)" zapíše "([^"]*)"$/) do |pole, text|
  step "je v adr. poli \"#{pole}\" text \"#{text}\""
end

When(/^je v adr. poli "([^"]*)" text "([^"]*)"$/) do |pole, text|
  page.should have_field(locator_pro_pole(pole))
  #puts("V poli #{locator_pro_pole(pole)} je místo \"#{text}\" jen \"#{page.find_field(locator_pro_pole(pole)).value}\"")
  page.should have_field(locator_pro_pole(pole), :with => text)
end

When /^zapíšu do adr. položky "([^"]*)" text "([^"]*)"$/ do |polozka, text|
  #fill_in(polozka, :with => text)
  fill_in(locator_pro_pole(polozka), :with => text)
end

When(/^kurzor se přesune na pole "([^"]*)"$/) do |polozka|
  focused_id=page.evaluate_script("document.activeElement.id")
  locator=locator_pro_pole(polozka)
  raise "Očekáváno, že aktivním prvkem bude #{locator}, ale je jím prvek #{focused_id}" if focused_id != locator
  #focused_element = page.driver.browser.switch_to.active_element
end

When(/^adresa (zčervená|zezelená)$/) do |barva|
  case barva
    when "zčervená"
      css_class="neuplna"
    when "zezelená"
      css_class="uplna"
  end
  page.should have_css("##{adresni_tabulka_id}.#{css_class}")
end

When(/^pracuji s adr. tabulkou "([^"]*)"$/) do |id_tabulky|
  @adresni_tabulka_id=id_tabulky
end

When(/^kód adresy bude nastaven na "([^"]*)"$/) do |kod|
  #nelze pri hidden field:  page.should have_field(locator_pro_pole("kod"), :with => kod)
  #logger.debug("PAGE: #{page.body}")
  #nefunguje pro hidden, ted uz ne elem = page.find_by_id(locator_pro_pole("kod"))
  #taky ne: elem = page.find("\##{locator_pro_pole("kod")}")
  elem = page.find(:input, "\##{locator_pro_pole("kod")}", visible: false)
  elem.value.should eq kod
end
When(/^kliknu (.*)x na nabídku "([^"]*)"$/) do |pocet, text_nabidky|
  sleep 1
  pocet.to_i.times do
    step "kliknu na nabídku \"#{text_nabidky}\""
end
end
When(/^počkám (\d+) sekund.?$/) do |pocet|
  sleep pocet.to_i.second
end