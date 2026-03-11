require_relative '../lib/water_dispenser'
require_relative '../lib/water_reservoir'
require_relative '../lib/vessel'

describe 'A water dispenser' do
    
    let(:reservoir) {WaterReservoir.new}
    let(:dispenser) {WaterDispenser.new(reservoir)}
    let(:vessel) {Vessel.new}

    it ("gets initialized with a reservoir object") {expect(dispenser.reservoir).to eq(reservoir)}

    it "can drain water from its reservior using a vessel" do
        expect(vessel.volume).to eq(100)
        expect(reservoir.current_water_volume).to eq(0)
        dispenser.dispense(vessel)
        expect(reservoir.current_water_volume).to eq(-100)
    end
        
end
