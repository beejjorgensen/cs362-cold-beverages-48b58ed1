class Vessel
  attr_reader :volume, :name

  def initialize(name, volume)
    @name = name
    @volume = volume
    @curr_volume = 0
  end

  def empty?
    @curr_volume == 0
  end

  def fill
    @curr_volume = volume
  end
end
