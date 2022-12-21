file = []
i = 0
while line = gets do
  file.push([line.chomp.to_i, i])
  i += 1
end
 
def mix(file)
  for i in 0...file.size do
    j = file.find_index {|n| n[1] == i}
    n = file[j]
    d = n[0] <=> 0
    for k in 1..(n[0].abs % (file.size - 1)) do
      nj = (j + d) % file.size
      temp = file[j]
      file[j] = file[nj]
      file[nj] = temp
      j = nj
    end
  end
end

f = Marshal.load(Marshal.dump(file))
mix(f)
j = f.find_index {|n| n[0] == 0}
ret_a = 0
for k in 1..3 do
  ret_a += f[(j + k*1000) % f.size][0]
end
puts(ret_a)

f = Marshal.load(Marshal.dump(file))
f.each {|n| n[0] *= 811589153}
10.times { mix(f) }
j = f.find_index {|n| n[0] == 0}
ret_b = 0
for k in 1..3 do
  ret_b += f[(j + k*1000) % f.size][0]
end
puts(ret_b)
