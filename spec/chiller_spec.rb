require_relative '../lib/chiller'

describe 'A chiller' do
  it 'has capacity' do
    chiller = Chiller.new
    expect(chiller.capacity).to eq(100)
  end

  it 'can add an item' do
    chiller = Chiller.new
    item = Item.new('Hot Sauce')
    chiller.add(item)
    expect(chiller.remaining_capacity).to eq(chiller.capacity - 1)
  end

  it 'can turn on and off' do
    chiller = Chiller.new
    expect(chiller.turn_on).to eq(:on)
    expect(chiller.turn_off).to eq(:off)
  end

  it 'can change the temperature by setting the level' do
    chiller = Chiller.new
    chiller.set_level(6)
    expect(chiller.temperature).to eq(70 - 6 * 5)
  end
end
