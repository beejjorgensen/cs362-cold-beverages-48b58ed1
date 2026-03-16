require_relative '../lib/chiller'
require_relative '../lib/item'

describe 'A chiller' do
    let(:chiller) {Chiller.new()}

    
    it "is initalized correctly" do
        expect(chiller.capacity).to eq(100)
        expect(chiller.temperature).to eq(chiller.get_room_temperature)
        expect(chiller.power).to eq(:off)
        expect(chiller.contents).to be_empty
    end

    it "will turn on" do
        chiller.turn_on
        expect(chiller.power).to eq(:on)
    end

    it "will turn off" do
        chiller.turn_off
        expect(chiller.power).to eq(:off)
    end

    it "will add items to the contents" do
        item = Item.new('test_item', 5)
        chiller.add(item)
        expect(chiller.contents).to include(item)
    end

    it "calculates remaining capacity correctly" do
        chiller = Chiller.new()
        item1 = Item.new("item1", 10)
        item2 = Item.new("item2", 20)
        chiller.add(item1)
        chiller.add(item2)
        expect(chiller.remaining_capacity).to eq(70)
    end

    it "properly sets the level" do
        chiller.set_level(5)
        expect(chiller.temperature).to eq(chiller.get_room_temperature - 5 * 5)
    end
end
