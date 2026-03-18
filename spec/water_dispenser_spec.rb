require_relative '../lib/water_dispenser'

describe 'A water dispenser' do
    let(:reservoir) { WaterReservoir.new(10, 10) }
    let(:dispenser) { WaterDispenser.new(reservoir) }

	it "has a reservoir" do
		expect(dispenser.reservoir).to eq(reservoir)
	end

	it "dispense vessel" do
		vessel = Vessel.new("FAKE", 5)
        dispenser.dispense(vessel)
		expect(reservoir.current_water_volume).to eq(5)
	end

	it "fills vessel when dispensing" do
		vessel = Vessel.new("FAKE", 5)
		expect(vessel).to be_empty

		dispenser.dispense(vessel)

		expect(vessel).to_not be_empty
	end

end
