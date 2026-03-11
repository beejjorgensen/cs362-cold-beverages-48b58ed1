
class WaterDispenser

  attr_reader :reservoir

  def initialize(reservoir)
    @reservoir = reservoir
  end

  def dispense(vessel)
    res_remain = reservoir.current_water_volume
    vol_remain = vessel.volume_remaining
    reservoir.drain(vol_remain)
    if vol_remain > res_remain then vessel.fill else vessel.add(res_remain) end
  end

end
