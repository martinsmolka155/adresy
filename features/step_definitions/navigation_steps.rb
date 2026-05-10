#encoding: utf-8


Given /^jsem na (.*)$/ do |kde|
  visit path_to(kde)
end


Pokud /^(?:chci si|si chci) zobrazit (.*)$/ do |co|
  step "jsem na #{co}"
end


Then /^(?:bych měl|měl bych) být na (.*)$/ do |page_name|
  if current_path.respond_to? :should
    current_path.should == path_to(page_name)
  else
    assert_equal path_to(page_name), current_path
  end

end

Then /^(?:bych měl|měl bych) být přesměrován na (.*)$/ do |page_name|
  if current_path.respond_to? :should
    current_path.should == path_to(page_name)
  else
    assert_equal path_to(page_name), current_path
  end

end

Then /^(?:bych měl|měl bych) být zpět na detailu smlouvy$/ do
  if current_path.respond_to? :should
    current_path.should == smlouva_path(@smlouva)
  else
    assert_equal smlouva_path(@smlouva), current_path
  end

end

When /^otevřu si ji$/ do
  if defined?(@smlouva)
    step 'otevřu si smlouvu'
  elsif defined?(@zadost)
    step 'otevřu si žádost'
  elsif defined?(@nemovitost)
    step 'otevřu si nemovitost'
  else
    raise 'nevím co otevřít!'
  end
end

When /^otevřu si její editaci$/ do
  if defined?(@smlouva)
    step 'otevřu si editaci smlouvy'
  elsif defined?(@zadost)
    step 'otevřu si editaci žádosti'
  elsif defined?(@nemovitost)
    step 'otevřu si editaci nemovitosti'
  else
    raise 'nevím co otevřít!'
  end
end
