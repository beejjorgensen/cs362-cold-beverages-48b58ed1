require_relative '../lib/freezer'
require_relative '../lib/item'

describe 'A freezer' do
    let(:freezer) {Freezer.new()}

    
    it "is initalized correctly" do
        expect(freezer.capacity).to eq(100)
        expect(freezer.temperature).to eq(freezer.get_room_temperature)
        expect(freezer.power).to eq(:off)
        expect(freezer.contents).to be_empty
    end

    it "will turn on" do
        freezer.turn_on
        expect(freezer.power).to eq(:on)
    end

    it "will turn off" do
        freezer.turn_off
        expect(freezer.power).to eq(:off)
    end

    it "will add items to the contents" do
        item = Item.new('test_item', 5)
        freezer.add(item)
        expect(freezer.contents).to include(item)
    end

    it "calculates remaining capacity correctly" do
        freezer = Freezer.new()
        item1 = Item.new("item1", 10)
        item2 = Item.new("item2", 20)
        freezer.add(item1)
        freezer.add(item2)
        expect(freezer.remaining_capacity).to eq(70)
    end

    it "properly sets the level" do
        freezer.set_level(5)
        expect(freezer.temperature).to eq(freezer.get_room_temperature - 5 * 10)
    end


end
