require_relative "point"

DIRS = [
  [[ 0, -1], [-1, -1], [ 1, -1]],
  [[ 0,  1], [-1,  1], [ 1,  1]],
  [[-1,  0], [-1, -1], [-1,  1]],
  [[ 1,  0], [ 1, -1], [ 1,  1]]
].map {|d| d.map { |p| Point.new(p[0], p[1]) }}

y = 0
elves = []
while line = gets do
  line.chomp.chars.each_with_index do |c, x|
    elves << Point.new(xSET.x, y + OFFSET.y) if c == "#"
  end
  sx = line.chomp.size
  y += 1
end

for t in 0...10 do
  board.fill(false)
  nboard = {}
  elves.each {|e| board.put(e, true)}
  puts(board)

  for e in elves do
    for i in 0..3 do
      d = (i + t) % 4
      free = true
      for j in 0..2 do
        if board.get(e + DIRS[d][j]) then
          free = false
          break
        end
      end
      if free then
        e = e + DIRS[d][0]
        other = confl[e]
        if other then
          e = e - DIRS[d][0]
          other = other - DIRS[d][0]
        end
        nboard.put(e, e)
      end
    end
  end
end
