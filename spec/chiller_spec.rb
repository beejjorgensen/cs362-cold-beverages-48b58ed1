require_relative '../lib/chiller'
require_relative '../lib/item'

describe 'A chiller' do

  it 'starts at room temperature' do
    c = Chiller.new
    expect(c.temperature).to eq(70)
  end

  it 'has a default capacity of 100' do
    c = Chiller.new
    expect(c.capacity).to eq(100)
  end

  it 'can have a custom capacity' do
    c = Chiller.new(50)
    expect(c.capacity).to eq(50)
  end

  it 'has full remaining capacity when empty' do
    c = Chiller.new(100)
    expect(c.remaining_capacity).to eq(100)
  end

  it 'reduces remaining capacity when items are added' do
    c = Chiller.new(100)
    item = Item.new('Champagne', 8)
    c.add(item)
    expect(c.remaining_capacity).to eq(100 - 8)
  end

  it 'sets the temperature based on level' do
    c = Chiller.new
    c.set_level(5)
    expect(c.temperature).to eq(45)
  end

end
