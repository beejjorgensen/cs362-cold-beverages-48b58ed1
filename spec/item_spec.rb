require_relative '../lib/item'

describe 'An item of food or a beverage' do
	it "has a name and volume" do
		item = Item.new("Fake", 5)

		expect(item.name).to eq("Fake")
		expect(item.volume).to eq(5)
	end
end
