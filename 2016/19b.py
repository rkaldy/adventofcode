import sys, numpy

size=3012210

#1102
#  20
# 1  2
round = list(range(0,size))
i = 0
s = size
while s > 1:
    #print(round, i, ">")
    round[i] = 0
    s -= 1
    i = (i + 1) % size
    while round[i] == 0:
        i = (i + 1) % size
    #print(round, i, "+")
    if s == 1: break
    round[i] = 0
    s -= 1
    i = (i + 1) % size
    while round[i] == 0:
        i = (i + 1) % size
    i = (i + 1) % size
    while round[i] == 0:
        i = (i + 1) % size
print((round[i] + size // 2) % size + 1)
