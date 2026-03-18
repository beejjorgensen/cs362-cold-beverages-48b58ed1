require_relative '../lib/freezer'

describe 'A freezer' do
    let(:freezer) { Freezer.new(12) }

	it "has capacity and room temperature" do
		expect(freezer.capacity).to eq(12)
		expect(freezer.temperature).to eq(70)
	end

	it "remaining capacity after adding items" do
		item1 = Item.new("item1", 4)
		item2 = Item.new("item2", 3)

		freezer.add(item1)
		freezer.add(item2)

		expect(freezer.remaining_capacity).to eq(5)
	end

	it "changes temperature when level is set" do
		freezer.set_level(3)
		expect(freezer.temperature).to eq(40)
	end

end
