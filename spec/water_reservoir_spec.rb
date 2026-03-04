require_relative '../lib/water_reservoir'

describe 'A water reservoir' do

  it 'has a default capacity of 10' do
    wr = WaterReservoir.new
    expect(wr.capacity).to eq(10)
  end

  it 'starts with 0 water by default' do
    wr = WaterReservoir.new
    expect(wr.current_water_volume).to eq(0)
  end

  it 'can be created with custom capacity and water' do
    wr = WaterReservoir.new(25, 18)
    expect(wr.capacity).to eq(25)
    expect(wr.current_water_volume).to eq(18)
  end

  it 'is empty when water volume is 0' do
    wr = WaterReservoir.new
    expect(wr).to be_empty
  end

  it 'is not empty when it has water' do
    wr = WaterReservoir.new(15, 7)
    expect(wr).to_not be_empty
  end

  it 'drains water' do
    wr = WaterReservoir.new(20, 12)
    wr.drain(4)
    expect(wr.current_water_volume).to eq(12 - 4)
  end

  it 'does not go below zero when draining' do
    wr = WaterReservoir.new(10, 3)
    wr.drain(7)
    expect(wr.current_water_volume).to eq(0)
  end

end
