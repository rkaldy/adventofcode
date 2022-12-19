require_relative "point"

class Rock
  def initialize(shape)
    @shape = []
    x, y = 0, 0
    for c in shape.chars do
      if c == '#' then
        @shape.push(Point.new(x, y)) 
      elsif c == '|' then
        y -= 1
        x = -1
      end
      x += 1
    end
  end

  def clone
    new = Rock.new
    new.shape = @shape.map {&:clone}
    return new
  end

  def move(d, space)
    for s in @shape do
      return false if space.get(s + d)
    end
    @shape.map! {|s| s += d}
    return true
  end

  def check

  def place(space)
    @shape.each {|s| shape.put(s, true) }
  end

  def to_s
    @shape.join(" ")
  end
end


ROCKS = [
  Rock.new("####"),
  Rock.new(".#.|###|.#."),
  Rock.new("..#|..#|###"),
  Rock.new("#|#|#|#"),
  Rock.new("##|##")
]

puts(ROCKS)
r = ROCKS[0].clone
space = Array2d.new(
