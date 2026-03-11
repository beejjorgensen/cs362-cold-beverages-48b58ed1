require_relative '../lib/water_dispenser'

describe 'A water dispenser' do
  it 'has a reservoir' do
    reservoir = WaterReservoir.new()
    dispenser = WaterDispenser.new(reservoir)
    expect(dispenser.reservoir).to eq(reservoir)
  end

  it 'dispenses into a vessel' do
    reservoir = WaterReservoir.new()
    dispenser = WaterDispenser.new(reservoir)
    vessel = Vessel.new('Vessel', 1)

    dispenser.dispense(vessel)
    expect(vessel).to_not be_empty
  end
  
  it 'drains the reservoir' do
    reservoir = WaterReservoir.new(10,10)
    dispenser = WaterDispenser.new(reservoir)
    vessel = Vessel.new('Vessel', 1)

    dispenser.dispense(vessel)
    expect(reservoir.current_water_volume).to eq(9)
  end
end
