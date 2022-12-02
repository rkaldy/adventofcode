score = 0
while line = gets
  a = line[0].ord - 'A'.ord
  b = line[2].ord - 'X'.ord
  score += b * 3 + (a + b - 1) % 3 + 1
end
puts score
