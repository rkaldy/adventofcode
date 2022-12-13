require_relative "point"

def parse(stream)
  start, finish = nil
  board = []
  y = 1
  while line = stream.gets
    row = line.chomp.chars.map.with_index {|c, x|
      if c == 'S' then 
        start = Point.new(x + 1, y)
        1
      elsif c == 'E' then 
        finish = Point.new(x + 1, y)
        26
      else 
        c.ord - 'a'.ord + 1
      end
    }
    board[y] = [99] + row + [99]
    y += 1
  end
  board[0] = [99] * board[1].size
  board[y] = [99] * board[1].size
  return start, finish, board
end

def pprint(board)
  for y in 0...board.size do
    for x in 0...board[0].size do
      d =   board[y][x]
      if d > 100 then
        print " . "
      else
        printf "%2i ", d
      end
    end
    print "\n"
  end
end

def find(start, step_cond, finish_cond, board)
  dist = Array.new(board.size) { Array.new(board[0].size, 99999999) }
  dist[start.y][start.x] = 0
  queue = [start]
  band = 0
  loop do
    band += 1
    nqueue = []
    for p in queue do
      for d in DIR do
        q = p + d
        if step_cond.call(p, q) then
          if band < dist[q.y][q.x] then
            dist[q.y][q.x] = band
            return band if finish_cond.call(q)
            nqueue.push(q)
          end
        end
      end
    end
    queue = nqueue
  end
end


start, finish, board = parse($stdin)
puts(find(start, ->(p, q) { board[q.y][q.x] - board[p.y][p.x] <= 1 }, ->(p) { p == finish }, board))
puts(find(finish, ->(p, q) { board[q.y][q.x] != 99 && board[q.y][q.x] - board[p.y][p.x] >= -1 }, ->(p) { board[p.y][p.x] == 1 }, board))
