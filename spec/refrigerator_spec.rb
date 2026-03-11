require_relative '../lib/refrigerator'
require_relative '../lib/water_reservoir'
require_relative '../lib/water_dispenser'
require_relative '../lib/freezer'
require_relative '../lib/chiller'

describe 'A refrigerator' do

    let(:chiller) {Chiller.new}
    let(:freezer) {Freezer.new}
    let(:water_reservoir) {WaterReservoir.new}
    let(:water_dispenser) {WaterDispenser.new(water_reservoir)}

    let(:refrigerator) {Refrigerator.new(chiller, freezer, water_dispenser, water_reservoir)}


    it ("has a chiller") {expect(refrigerator.chiller).to eq(chiller)}
    it ("has a freezer") {expect(refrigerator.freezer).to eq(freezer)}
    it ("has a water dispenser") {expect(refrigerator.water_dispenser).to eq(water_dispenser)}
    it ("has a water reservoir") {expect(refrigerator.water_reservoir).to eq(water_reservoir)}
    it ("starts as off") {expect(refrigerator.power).to eq(:off)}

    it ("can print its total capacity") {expect(refrigerator.total_capacity).to eq(200)}
    it ("can print its remaining capacity") {expect(refrigerator.remaining_capacity).to eq(200)}

    it ("can turn on") do
        refrigerator.plug_in
        expect(refrigerator.power).to eq(:on)
    end

    it ("can turn off") do
        refrigerator.plug_in
        refrigerator.unplug
        expect(refrigerator.power).to eq(:off)
    end

    it ("can print out") do
        expect(refrigerator.to_s).to include("Power")
    end

end
