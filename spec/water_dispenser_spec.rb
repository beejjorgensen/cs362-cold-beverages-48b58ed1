require_relative '../lib/water_dispenser'
require_relative '../lib/water_reservoir'
require_relative '../lib/vessel'

describe 'A water dispenser' do

  it 'has a reservoir' do
    wr = WaterReservoir.new(15, 9)
    wd = WaterDispenser.new(wr)
    expect(wd.reservoir).to eq(wr)
  end

  it 'drains the reservoir when dispensing' do
    wr = WaterReservoir.new(15, 9)
    wd = WaterDispenser.new(wr)
    v = Vessel.new('Bottle', 3)
    wd.dispense(v)
    expect(wr.current_water_volume).to eq(9 - 3)
  end

  it 'fills vessel when dispensing' do
    wr = WaterReservoir.new(15, 9)
    wd = WaterDispenser.new(wr)
    v = Vessel.new('Bottle', 3)
    wd.dispense(v)
    expect(v).to_not be_empty
  end

end
