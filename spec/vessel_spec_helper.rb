RSpec::Matchers.define :be_empty do
  match do |vessel|
    vessel.empty?
  end
end