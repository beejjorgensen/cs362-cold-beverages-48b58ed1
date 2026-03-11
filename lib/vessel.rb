class Vessel
  attr_reader :volume, :name, :filled_volume

  def initialize(name='FAKE', volume=100)
    @name = name
    @volume = volume
    @filled_volume = 0
  end

  def empty?
    @filled_volume == 0 ? true : false
  end

  def fill
    @filled_volume = @volume
  end

end
