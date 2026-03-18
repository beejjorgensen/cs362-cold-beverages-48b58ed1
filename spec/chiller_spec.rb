require_relative '../lib/chiller'

describe 'A chiller' do
    let(:chiller) { Chiller.new(10) }

	it "has capacity and room temperature" do
		expect(chiller.capacity).to eq(10)
		expect(chiller.temperature).to eq(70)
	end

	it "capacity after adding items" do
		item1 = Item.new("item1", 3)
		item2 = Item.new("item2", 2)

		chiller.add(item1)
		chiller.add(item2)

		expect(chiller.remaining_capacity).to eq(5)
	end

	it "changes temperature when level is set" do
		chiller.set_level(4)
		expect(chiller.temperature).to eq(50)
	end

end
