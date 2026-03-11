require_relative '../lib/water_reservoir'

describe 'A water reservoir' do
  it 'has a capacity and volume' do
    reservoir = WaterReservoir.new
    expect(reservoir.capacity).to eq(10)
    expect(reservoir.current_water_volume).to eq(0)
  end

  it 'is initially empty' do
    reservoir = WaterReservoir.new
    expect(reservoir.empty?).to eq(true)
  end

  it 'is no longer empty when we fill it' do
    reservoir = WaterReservoir.new
    reservoir.fill
    expect(reservoir.empty?).to eq(false)
  end

  it 'drains the expected amount' do
    reservoir = WaterReservoir.new
    reservoir.fill
    water = 3
    reservoir.drain(water)
    expect(reservoir.current_water_volume).to eq(reservoir.capacity - water)
  end

  it 'fills to capacity' do
    reservoir = WaterReservoir.new
    reservoir.fill
    expect(reservoir.current_water_volume).to eq(reservoir.capacity)
  end

  it 'water level cannot go below 0' do
    reservoir = WaterReservoir.new(10, 10)
    reservoir.drain(10)
    reservoir.drain(5)
    expect(reservoir.empty?).to eq(true)
    
    reservoir.fill
    reservoir.drain(11)
    expect(reservoir.empty?).to eq(true)
  end

  it 'water level cannot go above capacity' do
    reservoir = WaterReservoir.new
    reservoir.fill
    reservoir.add(1)

    expect(reservoir.current_water_volume).to eq(reservoir.capacity)
  end
end
