require_relative '../lib/item'

describe 'An item of food or a beverage' do
    item = Item.new('test_item', 5)
    it "has a name and a volume" do
        expect(item.name).to eq('test_item')
        expect(item.volume).to eq(5)
    end
end
