class Item
  attr_reader :name, :volume

  def initialize(name = 'FAKE', volume = 100)
    @name = name
    @volume = volume
  end

  def name 
    @name
  end 

  def volume
    @volume
  end
end
