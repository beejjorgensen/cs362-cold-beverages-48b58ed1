require_relative '../lib/water_dispenser'
require_relative '../lib/water_reservoir'
require_relative '../lib/vessel'

describe 'A water dispenser' do


    it "has a a reservoir" do
        reservoir = WaterReservoir.new(100, 100)
        dispenser = WaterDispenser.new(reservoir)
        expect(dispenser.reservoir).to be_a(WaterReservoir)
    end

    it "reservoir's volume will the inital minus the vessel volume" do
        reservoir = WaterReservoir.new(100, 100)
        dispenser = WaterDispenser.new(reservoir)
        vessel = Vessel.new('test_vessel', 50)
        dispenser.dispense(vessel)
        expect(dispenser.reservoir.current_water_volume).to eq(50)
    end
end
