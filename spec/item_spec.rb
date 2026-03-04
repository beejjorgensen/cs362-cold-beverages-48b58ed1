require_relative '../lib/item'

describe 'An item of food or a beverage' do

  it 'has a name' do
    i = Item.new('Drink', 4)
    expect(i.name).to eq('Drink')
  end

  it 'has a volume' do
    i = Item.new('Drink', 4)
    expect(i.volume).to eq(4)
  end

end
