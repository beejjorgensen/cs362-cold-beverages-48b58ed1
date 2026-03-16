require_relative '../lib/refrigerator'

describe 'A refrigerator' do
    let(:chiller) {Chiller.new()}
    let(:freezer) {Freezer.new()}
    let(:reservoir) {WaterReservoir.new()}
    let(:dispenser) {WaterDispenser.new(reservoir)}
    let(:fridge) {Refrigerator.new(chiller, freezer, dispenser, reservoir)}

    
    it "is initalized correctly" do
        expect(fridge.chiller).to be_a(Chiller)
        expect(fridge.freezer).to be_a(Freezer)
        expect(fridge.water_dispenser).to be_a(WaterDispenser)
        expect(fridge.water_reservoir).to be_a(WaterReservoir)
        expect(fridge.power).to eq(:off)
    end

    it "will add items to the chiller" do
        item = Item.new('test_item', 5)
        fridge.chill(item)
        expect(fridge.chiller.contents).to include(item)
    end

    it "will add items to the freezer" do
        item = Item.new('test_item', 5)
        fridge.freeze(item)
        expect(fridge.freezer.contents).to include(item)
    end

    it "verifies the total capacity is adding both the chiller and freezer capacity" do
        expect(fridge.total_capacity).to eq(fridge.chiller.capacity + fridge.freezer.capacity)
    end

    it "verifies the total capacity is adding both the chiller and freezer capacity" do
        expect(fridge.remaining_capacity).to eq(fridge.chiller.remaining_capacity + fridge.freezer.remaining_capacity)
    end

    it "verifies all components turn on when plugged in" do
        fridge.plug_in
        expect(fridge.power).to eq(:on)
        expect(fridge.chiller.power).to eq(:on)
        expect(fridge.freezer.power).to eq(:on)
    end

    it "verifies all components turn off when unplugged" do
        fridge.unplug
        expect(fridge.power).to eq(:off)
        expect(fridge.chiller.power).to eq(:off)
        expect(fridge.freezer.power).to eq(:off)
    end 

    it "verifies chiller level changes correctly" do
        level = 100
        fridge.set_chiller_level(level)
        expect(fridge.chiller.temperature).to eq(fridge.chiller.get_room_temperature - level * 5)
    end

    it "verifies freezer level changes correctly" do
        level = 100
        fridge.set_freezer_level(level)
        expect(fridge.freezer.temperature).to eq(fridge.freezer.get_room_temperature - level * 10)
    end

    it "makes sure the printed output is correct" do
        expect(fridge.to_s).to eq(<<~STATUS)
            Power: #{fridge.power}
            Storage: #{fridge.remaining_capacity} of #{fridge.total_capacity} available
            Temps: Chiller is #{fridge.chiller.temperature}, Freezer is #{fridge.freezer.temperature}
            Water: Reservoir has #{fridge.water_reservoir.current_water_volume} remaining.
        STATUS
    end

end
