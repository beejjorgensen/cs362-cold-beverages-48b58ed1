require_relative '../lib/refrigerator'
require_relative '../lib/chiller'
require_relative '../lib/freezer'
require_relative '../lib/water_dispenser'
require_relative '../lib/water_reservoir'
require_relative '../lib/item'
require_relative '../lib/vessel'

describe 'A refrigerator' do

  before(:each) do
    @chiller = Chiller.new(100)
    @freezer = Freezer.new(100)
    @wr = WaterReservoir.new(10, 5)
    @wd = WaterDispenser.new(@wr)
    @fridge = Refrigerator.new(@chiller, @freezer, @wd, @wr)
  end

  it 'has a chiller' do
    expect(@fridge.chiller).to eq(@chiller)
  end

  it 'has a freezer' do
    expect(@fridge.freezer).to eq(@freezer)
  end

  it 'has a water dispenser' do
    expect(@fridge.water_dispenser).to eq(@wd)
  end

  it 'has a water reservoir' do
    expect(@fridge.water_reservoir).to eq(@wr)
  end

  it 'has total capacity' do
    expect(@fridge.total_capacity).to eq(200)
  end

  it 'has remaining capacity' do
    expect(@fridge.remaining_capacity).to eq(200)
  end

  it 'can chill an item' do
    item = Item.new('Ketchup', 3)
    @fridge.chill(item)
    expect(@fridge.remaining_capacity).to eq(200 - 3)
  end

  it 'can freeze an item' do
    item = Item.new('Mustard', 2)
    @fridge.freeze(item)
    expect(@fridge.remaining_capacity).to eq(200 - 2)
  end

  it 'can be plugged in' do
    @fridge.plug_in
    @fridge.set_chiller_level(5)
    expect(@chiller.temperature).to eq(45)
  end

  it 'can be unplugged' do
    @fridge.plug_in
    @fridge.unplug
    expect(@fridge.chiller.temperature).to eq(70)
  end

  it 'sets chiller level' do
    @fridge.set_chiller_level(3)
    expect(@chiller.temperature).to eq(55)
  end

  it 'sets freezer level' do
    @fridge.set_freezer_level(3)
    expect(@freezer.temperature).to eq(40)
  end

  it 'has a string representation' do
    expect(@fridge.to_s).to include('Power:')
  end

end
