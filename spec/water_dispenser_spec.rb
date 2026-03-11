require_relative '../lib/water_dispenser'
require_relative '../lib/water_reservoir'
require_relative '../lib/vessel'

describe 'A water dispenser' do
    
    let(:reservoir) {WaterReservoir.new(10, 100)}
    let(:dispenser) {WaterDispenser.new(reservoir)}
    let(:vessel) {Vessel.new}

    it ("gets initialized with a reservoir object") {expect(dispenser.reservoir).to eq(reservoir)}

    it "can drain water from its reservior using a vessel and fills the vessel before doing so" do
        dispenser.dispense(vessel)
        expect(vessel.empty?).to eq(false)
        expect(reservoir.current_water_volume).to eq(0)
    end
end
