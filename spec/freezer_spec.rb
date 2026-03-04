require_relative '../lib/freezer'
require_relative '../lib/item'

describe 'A freezer' do

  it 'starts at room temperature' do
    f = Freezer.new
    expect(f.temperature).to eq(70)
  end

  it 'has a default capacity of 100' do
    f = Freezer.new
    expect(f.capacity).to eq(100)
  end

  it 'can have a custom capacity' do
    f = Freezer.new(50)
    expect(f.capacity).to eq(50)
  end

  it 'has full remaining capacity when empty' do
    f = Freezer.new(100)
    expect(f.remaining_capacity).to eq(100)
  end

  it 'reduces remaining capacity when items are added' do
    f = Freezer.new(100)
    item = Item.new('Ice Cream', 10)
    f.add(item)
    expect(f.remaining_capacity).to eq(100 - 10)
  end

  it 'sets the temperature based on level' do
    f = Freezer.new
    f.set_level(5)
    expect(f.temperature).to eq(20)
  end

end
