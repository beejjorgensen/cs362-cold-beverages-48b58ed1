class WaterDispenser

  attr_reader :reservoir

  def initialize(reservoir)
    @reservoir = reservoir
  end

  def dispense(vessel)
    dispensed = reservoir.drain(vessel.volume)
    vessel.fill(dispensed)
  end

end
