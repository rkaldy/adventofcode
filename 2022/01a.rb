max = 0
a = 0
while s = gets
  if s == "\n"
    if a > max then 
      max = a 
    end
    a = 0
  else
    a += s.chomp.to_i
  end
end
if a > max then max = a end
puts max
