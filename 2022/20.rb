file = []
i = 0
while line = gets do
  file.push([i, line.chomp.to_i])
  i += 1
end

for n in file do
  i = n[0]
  j = (n[0] + n[1]) % file.size
  if j > i then
    for m in file do
      if m[0].between?(i, j) then
        m[0] -= 1
      end
    end
  elsif j < i then
    for m in file do
      if m[0].between?(j, i) then
        m[0] += 1
      end
    end
  end
  n[0] = j
  puts(file.sort_by{|n| n[0]}.map{|n| n[1]}.inspect)
end

