#encoding: utf-8

#path which enable to slow down Selenium Webdriver on demand
#in a step definition, call:
#    set_speed(:slow)
#or:
#   set_speed(:medium)
#To reset, call:
#   set_speed(:fast)

require 'selenium-webdriver'
Capybara.register_driver :selenium_nocache_firefox do |app|
  profile = Selenium::WebDriver::Chrome::Profile.new
  profile["extensions.update.enabled"] = false
  profile["app.update.enabled"] = false
  profile["app.update.auto"] = false
  profile["browser.cache.disk.enable"] = false
  profile["browser.cache.memory.enable"] = false
  profile["browser.cache.offline.enable"] = false
  profile["network.http.use-cache"] = false

  # Capybara::Selenium::Driver.new(app, :browser => :chrome, :profile => profile)
  Capybara::Selenium::Driver.new(app, :browser => :chrome)
end

#protoze pak zustavaly v Cache informace mezi testy
Capybara.javascript_driver = :selenium_nocache_firefox

module ::Selenium::WebDriver::Firefox
  class Bridge
    attr_accessor :speed

    def execute(*args)
      result = raw_execute(*args)['value']
      case speed
        when :slow
          sleep 0.7
        when :medium
          sleep 0.2
      end
      result
    end
  end
end

#create step for Cucumber
def set_speed(speed)
  begin
    page.driver.browser.send(:bridge).speed=speed
  rescue
  end
end

#nice article of using tags @selenium, @culerity or @javascript
# http://openmonkey.com/blog/2010/04/09/javascript-testing-with-cucumber-and-capybara/




