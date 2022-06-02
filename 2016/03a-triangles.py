with open("03.in", "r") as f:
    tr = 0
    for line in f:
        s = [int(i) for i in line.strip().split()]
        s.sort();
        if s[0] + s[1] > s[2]: tr += 1

print tr
