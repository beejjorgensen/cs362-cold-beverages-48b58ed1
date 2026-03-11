require_relative '../lib/freezer'

describe 'A freezer' do

    let(:freezer) {Freezer.new}


    it ("has a capacity") {expect(freezer.capacity).to eq(100)}
    it ("has a temperature") {expect(freezer.temperature).to eq(70)}

    it ("can return its remaining capacity") {expect(freezer.remaining_capacity).to eq(100)}
    it "can set its temperature" do 
      freezer.set_level(2)
      expect(freezer.temperature).to eq(50)
    end
end
