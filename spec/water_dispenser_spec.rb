require_relative '../lib/water_dispenser'

describe 'A water dispenser' do
  it 'stores the reservoir' do
    reservoir = double("reservoir")
    dispenser = WaterDispenser.new(reservoir)
    expect(dispenser.reservoir).to eq(reservoir)
  end

  it 'drains water from the reservoir when dispensed' do
    reservoir = double("reservoir")
    vessel = double("vessel", volume:10)
    dispenser = WaterDispenser.new(reservoir)
  
    expect(reservoir).to receive(:drain).with(10)
    allow(vessel).to receive(:fill)
    dispenser.dispense(vessel)
  end

  it 'fills the vessel when dispensing water' do
      reservoir = double("reservoir")
      vessel = double("vessel", volume: 10)

      dispenser = WaterDispenser.new(reservoir)

      expect(reservoir).to receive(:drain).with(10)
      expect(vessel).to receive(:fill)

      dispenser.dispense(vessel)
  end
end
