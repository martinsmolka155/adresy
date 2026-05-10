#encoding: utf-8


When /^(?:pak )?kliknu na "([^"]*)"$/ do |co|
  click_link_or_button(co)
end

When /^(?:pak )?kliknu na odkaz "([^"]*)"$/ do |co|
  click_link(co)
end

When /^(?:pak )?kliknu na tlačítko "([^"]*)"$/ do |co|
  click_button(co)
end

When /^(?:pak )?kliknu na checkbox "([^"]*)"$/ do |co|
  page.check(co)
end

When /^(?:pak )?odkliknu checkbox "([^"]*)"$/ do |co|
  page.uncheck(co)
end

When /^(?:pak )?potvrdím zápis$/ do
  alert = page.driver.browser.switch_to.alert
  alert.accept
end
When(/^počkám na ajax odezvu$/) do
  while page.has_xpath?("id('ajax_pracuje')")
    sleep 1
  end
end