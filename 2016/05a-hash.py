import hashlib

doorid = "abbhdwsy"
pswd = ""
index = 0
hash = ""

while len(pswd) < 8:
    while True:
        index += 1
        hash = hashlib.md5(doorid + str(index)).hexdigest()
        if (hash[0:5] == "00000"): break
    pswd += hash[5:6]
    print index, hash

print pswd
