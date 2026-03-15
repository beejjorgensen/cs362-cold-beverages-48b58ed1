require_relative '../lib/water_reservoir'

describe 'A water reservoir' do
  it 'stores its capacity and initial water volume' do
    reservoir = WaterReservoir.new(20, 5)
    expect(reservoir.capacity).to eq(20)
    expect(reservoir.current_water_volume).to eq(5)
  end

  it 'is empty when water volume is at zero' do
    reservoir = WaterReservoir.new(10, 0)
    expect(reservoir).to be_empty
  end

  it 'is not empty when it has water' do
    reservoir = WaterReservoir.new(10, 5)

    expect(reservoir).to_not be_empty
  end 

  it 'fills the reservoir to capacity' do
    reservoir = WaterReservoir.new(10, 2)
    reservoir.fill
    expect(reservoir.current_water_volume).to eq(10)
  end 

  it 'does not allow water volume to go below zero' do
    reservoir = WaterReservoir.new(10, 5)
    reservoir.drain(10)
    expect(reservoir.current_water_volume).to eq(0)
  end
end

