#encoding: utf-8
#language: cs
#CZ verze ("cucumber --i18n cs")

#module WithinHelpers
#  def with_scope(locator)
#    locator ? within(*selector_for(locator)) { yield } : yield
#  end
#end


# Single-line step scoper
When /^(.*) uvnitř ([^:]+)$/ do |step, parent|
  with_scope(parent) { When step }
end

# Multi-line step scoper
When /^(.*) uvnitř ([^:]+):$/ do |step, parent, table_or_string|
  with_scope(parent) { Když "#{step}:", table_or_string }
end


class String
  #make css id or class name from string
  def csserize
    self.downcase #.gsub(" ", "_") # I prefer css with underscores
  end
end

module WithinHelpers
  def with_scope(locator, css_type=nil)
    locator = convert_locator_to_css(locator, css_type) if locator and css_type
    #puts("LOCATOR: #{locator}")
    locator ? within(locator) { yield } : yield
  end

  def convert_locator_to_css(locator, css_type)
    locator = locator.csserize
    return locator if locator =~ /^[.#]/
    css_type==:css_class ? ".#{locator}" : "##{locator}"
  end
end
World(WithinHelpers)

When /^provedu refresh stránky$/ do
# puts "DEBUG - The page for #{current_path}"
  case Capybara::current_driver
    when :selenium
      visit page.driver.browser.current_url
    when :racktest
      visit [current_path, page.driver.last_request.env['QUERY_STRING']].reject(&:blank?).join('?')
    when :culerity
      page.driver.browser.refresh
    else
      raise "unsupported driver, use rack::test or selenium/webdriver"
  end
end

When(/^vypnu kešování$/) do
  Capybara.current_driver = :selenium_nocache_firefox
end

When(/^zapnu kešování$/) do
  Capybara.use_default_driver # switch back to default driver
end