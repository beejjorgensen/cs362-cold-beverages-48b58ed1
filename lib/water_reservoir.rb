class WaterReservoir

  attr_reader :capacity, :current_water_volume

  def initialize(capacity = 10, initial_water_volume = 0)
    @capacity = capacity
    @current_water_volume = initial_water_volume
  end

  def empty?
    @current_water_volume == 0
  end

  def fill
    @current_water_volume = capacity
  end

  def drain(volume)
    @current_water_volume -= volume
    if self.current_water_volume < 0 then @current_water_volume = 0 end
  end

  def add(volume)
    @current_water_volume += volume
    if self.current_water_volume > self.capacity then @current_water_volume = self.capacity end
  end

end
