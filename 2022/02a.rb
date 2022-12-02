score = 0
while line = gets
  a = line[0].ord - 'A'.ord
  b = line[2].ord - 'X'.ord
  score += (b - a + 1) % 3 * 3 + b + 1
end
puts score
