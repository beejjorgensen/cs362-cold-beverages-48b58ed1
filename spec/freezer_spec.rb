require_relative '../lib/freezer'

describe 'A freezer' do
  it 'has capacity' do
    freezer = Freezer.new
    expect(freezer.capacity).to eq(100)
  end

  it 'can add an item' do
    freezer = Freezer.new
    item = Item.new('Hot Sauce')
    freezer.add(item)
    expect(freezer.remaining_capacity).to eq(freezer.capacity - 1)
  end

  it 'can turn on and off' do
    freezer = Freezer.new
    expect(freezer.turn_on).to eq(:on)
    expect(freezer.turn_off).to eq(:off)
  end

  it 'can change the temperature by setting the level' do
    freezer = Freezer.new
    freezer.set_level(6)
    expect(freezer.temperature).to eq(70 - 6 * 10)
  end

end
