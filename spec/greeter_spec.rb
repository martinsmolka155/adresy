require "spec_helper"

class RSpecGreeter
  def greet
    "Hello RSpec!"
  end
end

describe "Greeting" do

  it "should not say 'Hello RSpec!' when it receives the greet() message" do
    greeter = RSpecGreeter.new
    greeting = greeter.greet
    greeting.should_not == "Hello RSpec !"
  end

  it "should say 'Hello RSpec!' when it receives the greet() message" do
    greeter = RSpecGreeter.new
    greeting = greeter.greet
    greeting.should == "Hello RSpec!"
  end

end