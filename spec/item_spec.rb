require_relative '../lib/item'

describe 'An item of food or a beverage' do

    let(:item) {Item.new("FAKE", 10)}

    it ("has a name") {expect(item.name).to eq("FAKE")}
    it ("has a volume") {expect(item.volume).to eq(10)}

end
