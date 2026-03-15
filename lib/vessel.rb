class Vessel
  attr_reader :volume

  def initialize(name = 'FAKE', volume = 100)
    @name = name
    @volume = volume
    @filled = false
  end

  def name
    @name
  end

  def volume 
    @volume
  end 

  def empty?
    if @filled == false
      return true
    end 
  end 

  def fill
    @filled = true
  end
end
