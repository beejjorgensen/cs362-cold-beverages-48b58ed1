require_relative '../lib/refrigerator'

describe 'A refrigerator' do
    let(:chiller) { Chiller.new(30) }
    let(:freezer) { Freezer.new(20) }
    let(:water_reservoir) { WaterReservoir.new(10, 8) }
    let(:water_dispenser) { WaterDispenser.new(water_reservoir) }
    let(:refrigerator) { Refrigerator.new(chiller, freezer, water_dispenser, water_reservoir) }

	it "has a chiller, freezer, dispenser, and reservoir" do
		expect(refrigerator.chiller).to eq(chiller)
		expect(refrigerator.freezer).to eq(freezer)
		expect(refrigerator.water_dispenser).to eq(water_dispenser)
		expect(refrigerator.water_reservoir).to eq(water_reservoir)
	end

	it "returns total and remaining capacity" do
		expect(refrigerator.total_capacity).to eq(50)
		expect(refrigerator.remaining_capacity).to eq(50)

		refrigerator.chill(Item.new("item1", 5))
		refrigerator.freeze(Item.new("item2", 2))

		expect(refrigerator.remaining_capacity).to eq(43)
	end

	it "sets chiller and freezer levels" do
		refrigerator.set_chiller_level(2)
		refrigerator.set_freezer_level(3)

		expect(chiller.temperature).to eq(60)
		expect(freezer.temperature).to eq(40)
	end

	it "status to_s" do
		status = refrigerator.to_s

		expect(status).to include("Power: off")
		expect(status).to include("Storage: 50 of 50 available")
		expect(status).to include("Temps: Chiller is 70, Freezer is 70")
		expect(status).to include("Water: Reservoir has 8 remaining.")
	end

end
