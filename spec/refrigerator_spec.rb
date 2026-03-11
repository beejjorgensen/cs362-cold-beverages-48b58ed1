require_relative '../lib/refrigerator'

describe 'A refrigerator' do
  it 'has a chiller, freezer, water dispenser, and water reservoir' do
    c = Chiller.new
    f = Freezer.new
    r = WaterReservoir.new(10,10)
    d = WaterDispenser.new(r)
    refrigerator = Refrigerator.new(c, f, d, r)
    expect(refrigerator.chiller).to eq(c)
    expect(refrigerator.freezer).to eq(f)
    expect(refrigerator.water_dispenser).to eq(d)
    expect(refrigerator.water_reservoir).to eq(r)
  end

  it 'can add to chiller' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    item = Item.new("Mustard")
    refrigerator.chill(item)
    expect(refrigerator.chiller.remaining_capacity).to eq(refrigerator.chiller.capacity - 1)
  end

  it 'can add to freezer' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    item = Item.new("Mustard")
    refrigerator.freeze(item)
    expect(refrigerator.freezer.remaining_capacity).to eq(refrigerator.freezer.capacity - 1)
  end

  it 'total capacity is a combination of freezer and chiller' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    expect(refrigerator.total_capacity).to eq(refrigerator.freezer.capacity + refrigerator.chiller.capacity)
  end

  it 'remaining capacity is a combination of freezer and chiller' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    item = Item.new("Mustard")
    item2 = Item.new("Tabasco")
    refrigerator.freeze(item2)
    refrigerator.chill(item)
    expect(refrigerator.remaining_capacity).to eq(refrigerator.freezer.remaining_capacity + refrigerator.chiller.remaining_capacity)
  end

  it 'sets freezer and chiller levels' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    lvl = 5
    refrigerator.set_chiller_level(lvl)
    refrigerator.set_freezer_level(lvl)
    expect(refrigerator.freezer.temperature).to eq(70 - lvl * 10)
    expect(refrigerator.chiller.temperature).to eq(70 - lvl * 5)
  end

  it 'puts the correct string in to_s' do
    r = WaterReservoir.new(10,10)
    refrigerator = Refrigerator.new(Chiller.new, Freezer.new, WaterDispenser.new(r), r)
    refrigerator.plug_in
    string = <<~STATUS
              Power: on
              Storage: 200 of 200 available
              Temps: Chiller is 70, Freezer is 70
              Water: Reservoir has 10 remaining.
              STATUS
    expect(refrigerator.to_s).to eq(string)
  end

end
