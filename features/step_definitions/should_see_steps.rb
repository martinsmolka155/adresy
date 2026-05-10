#encoding: utf-8

Then /^(?:mi ukaž|ukaž mi) stránku$/ do
  save_and_open_page
end

Then /^(?:bych měl|měl bych) vidět "([^"]*)"$/ do |regexp|
  regexp = Regexp.new(regexp)

  if page.respond_to? :should
    page.should have_xpath('//*', :text => regexp)
  else
    assert page.has_xpath?('//*', :text => regexp)
  end
end


Then /^v bloku s id "([^"]*)" by mělo být "([^"]*)"$/ do |id, value|
  with_scope(id, :css_id) do
    page.should have_content(value)
  end
end

Then /^v prvku s id "([^"]*)" má být text "([^"]*)"$/ do |id, value|

  field = find_by_id(id)
  field_value = field.text
  if field_value.respond_to? :should
    field_value.should =~ /#{value}/
  else
    assert_match(/#{value}/, field_value)
  end

end

Then /^v položce "([^"]*)" by mělo být "([^"]*)"$/ do |field, value|

  field = find_field(field)
  field_value = (field.tag_name == 'textarea') ? field.text : field.value
  if field_value.respond_to? :should
    field_value.should =~ /#{value}/
  else
    assert_match(/#{value}/, field_value)
  end

end

Then /^v "([^"]*)" (?: uvnitř (.*))? by mělo být "([^"]*)"$/ do |field, parent, value|
  with_scope(parent) do
    field = find_field(field)
    field_value = (field.tag_name == 'textarea') ? field.text : field.value
    if field_value.respond_to? :should
      field_value.should =~ /#{value}/
    else
      assert_match(/#{value}/, field_value)
    end
  end
end

Then /^v "([^"]*)" by mělo být "([^"]*)"$/ do |css_selector, value|
  assert page.has_css?(css_selector, :text => value) , "V \"#{css_selector}\" mělo být \"#{value}\", ale není!"
end

Then /^(?:bych měl|měl bych) vidět v "([^"]*)" text "([^"]*)"$/ do |oblast, text|
   step "v \"#{oblast}\" by mělo být \"#{text}\""
end
