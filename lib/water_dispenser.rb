class WaterDispenser

  attr_reader :reservoir

  def initialize(reservoir)
    @reservoir = reservoir
  end

  def dispense(vessel)
    vessel.fill if (vessel.empty?)
    reservoir.drain(vessel.volume)
  end

end
