class Vessel
  attr_reader :volume, :name, :filled_volume

  def initialize(name='FAKE', volume=100)
    @name = name
    @volume = volume
    @filled_volume = 0
  end

  def empty?
    @filled_volume == 0
  end

  def fill
    @filled_volume = @volume
  end

  def volume_remaining
    @volume - @filled_volume
  end

  def add(vol)
    @filled_volume =+ vol
    if @filled_volume > @volume then @filled_volume = @volume end
  end

  def drain(vol)
    @filled_volume =- vol
    if @filled_volume < 0 then @filled_volume = 0 end
  end

end
