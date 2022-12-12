class Point
  attr_accessor :x, :y

  def initialize(x, y)
    @x, @y = x, y
  end

  def to_s
    "(#{@x}, #{@y})"
  end

  def hash
    [@x, @y].hash
  end

  def eql?(pt)
    @x == pt.x && @y == pt.y
  end

  def ==(pt)
    eql?(pt)
  end

  def clone
    Point.new(@x, @y)
  end

  def +(pt)
    Point.new(@x + pt.x, @y + pt.y)
  end

  def -(pt)
    Point.new(@x + pt.x, @y + pt.y)
  end

  def *(coef)
    Point.new(@x * coef, @y * coef)
  end

  def /(coef)
    Point.new(@x / coef, @y / coef)
  end
end

DIR = [Point.new(1, 0), Point.new(0, 1), Point.new(-1, 0), Point.new(0, -1)]
