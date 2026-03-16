class Vessel
  attr_reader :name, :volume

  def initialize(name, volume)
    @name = name
    @volume = volume
    @content = 0
  end

  def empty?
    @content == 0
  end

  def fill(amount = volume)
    @content = amount
  end

end
