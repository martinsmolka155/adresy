#encoding: utf-8


When /^zapíšu do položky "([^"]*)" text "([^"]*)"$/ do |polozka, text|
  fill_in(polozka, :with => text)
end

When /^vyberu "([^"]*)" z nabídky "([^"]*)"$/ do |value, field|
  select(value, :from => field)
end

Když /^checkbox "([^"]*)" (není|je) zaškrtnutý$/ do |locator, ano_ne|
  (ano_ne == "není") ? page.has_no_checked_field?(locator) : page.has_checked_field?(locator)
end

Pak /^checkbox "([^"]*)" by (ne)?měl být zaškrtnutý$/ do |locator,nemel|
    nemel ? page.has_no_checked_field?(locator) : page.has_checked_field?(locator)

end

A /^(checkbox|radiobutton) xpath "([^"]+)" by (ne)?měl být zaškrtnutý$/ do |prvek, xpath, ne|
  step "existuje xpath \"#{xpath}\""
  if ne
    assert !find(:xpath, xpath).checked?, "#{prvek} na xpath(\"#{xpath}\") by neměl být zaškrtnutý"
  else
    assert find(:xpath, xpath).checked?, "#{prvek} na xpath(\"#{xpath}\") by měl být zaškrtnutý"
  end
end

A /^existuje xpath "([^"]+)"$/ do |xpath|
  assert has_xpath?(xpath), "xpath \"#{xpath}\" nelze na stránce najít"
end

A /^existuje "([^"]+)" na xpath "([^"]+)"$/ do |prvek, xpath|
  assert has_xpath?(xpath), "#{prvek} nelze nalézt; možná se jen změnila xpath(\"#{xpath}\") cesta?"
end

A /^pole "([^"]+)" má hodnotu "([^"]*)"$/ do |id, text|
  assert has_field?(id), "Pole s id:#{id} nebylo nalezeno"
  if text.blank?
    assert find(:id, id).value.blank?, "Pole s id:#{id} není prázdné"
  else
    assert find(:id, id).value==text, "Pole s id:#{id} nemá správný text"
  end
end
