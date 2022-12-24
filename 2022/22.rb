require_relative "point"

board = []
MAPPING = {" " => nil, "." => 0, "#" => 1}
while (line = gets) != "\n" do
  board.push(line.chomp.chars.map {|c| MAPPING[c]})
end
path = gets.chomp.scan(/([0-9]+|[RL])/).flatten.map {|s| s == "L" || s == "R" ? s : s.to_i}

width = board.map(&:size).max
board.each {|row| row[width - 1] = nil if row.size < width}
board = Array2d.new(board)

p = Point.new(0, 0)
p.x += 1 while board.get(p) == nil
d = 0
SIZE = Point.new(board.width, board.height)
for s in path do
  if s == "L" then
    d = (d - 1) % 4
  elsif s == "R" then
    d = (d + 1) % 4
  else
    for i in 1..s do
      p = (p + DIR[d]) % SIZE
      p = (p + DIR[d]) % SIZE while board.get(p) == nil
      if board.get(p) == 1
        p = (p - DIR[d]) % SIZE
        p = (p - DIR[d]) % SIZE while board.get(p) == nil
        break
      end
    end
  end
end
puts((p.y + 1) * 1000 + (p.x + 1) * 4 + d)
