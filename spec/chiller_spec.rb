require_relative '../lib/chiller'

describe 'A chiller' do

    
    let(:chiller) {Chiller.new}


    it ("has a capacity") {expect(chiller.capacity).to eq(100)}
    it ("has a temperature") {expect(chiller.temperature).to eq(70)}

    it ("can return its remaining capacity") {expect(chiller.remaining_capacity).to eq(100)}
    it "can set its temperature" do 
      chiller.set_level(2)
      expect(chiller.temperature).to eq(60)
    end

end
