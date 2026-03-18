require_relative '../lib/water_reservoir'

describe 'A water reservoir' do
    let(:reservoir) { WaterReservoir.new(10, 0) }

	it "has capacity and current water volume" do
		expect(reservoir.capacity).to eq(10)
		expect(reservoir.current_water_volume).to eq(0)
	end

	it "is empty when current water volume is zero" do
		expect(reservoir.empty?).to eq(true)
	end

	it "fills" do
		reservoir.fill
		expect(reservoir.current_water_volume).to eq(10)
	end

	it "drains by an amount" do
		reservoir.fill
		reservoir.drain(3)
		expect(reservoir.current_water_volume).to eq(7)
	end

	it "does not go negative when drained past empty" do
		reservoir.drain(3)
		expect(reservoir.current_water_volume).to eq(0)
	end

end
