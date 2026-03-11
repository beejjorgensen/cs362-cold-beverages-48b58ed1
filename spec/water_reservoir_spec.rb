require_relative '../lib/water_reservoir'

describe 'A water reservoir' do

    let(:reservoir) {WaterReservoir.new}

    before(:each) do
        reservoir.current_water_volume = 0
    end

    it ("is initialized with a capacity of 10") {expect(reservoir.capacity).to eq(10)}
    it ("is initialized with a volume of 0") {expect(reservoir.current_water_volume).to eq(0)}

    describe "unit tests" do
        it "knows when it is empty" do
            expect(reservoir.empty?).to eq(true)
            reservoir.current_water_volume = 10
            expect(reservoir.empty?).to eq(false)
        end

        it "can be filled" do
            reservoir.fill
            expect(reservoir.current_water_volume).to eq(reservoir.capacity)
        end

        it "can drain a specific amount of water" do
            reservoir.current_water_volume = 10
            reservoir.drain(5)
            expect(reservoir.current_water_volume).to eq(5)
        end

        it "cannot drain a specific amount of water if it doesn't have it" do
            reservoir.drain(5)
            expect(reservoir.current_water_volume).to eq(0)
        end
    end

end
