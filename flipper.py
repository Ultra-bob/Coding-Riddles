ops = input()

h = 0
v = 0
for op in ops:
    if op == "H":
        h += 1
    elif op == "V":
        v += 1

if v % 2 == 0 and h % 2 == 0:
    print("1 2\n3 4")
elif v % 2 == 0:
    print("3 4\n1 2")
elif h % 2 == 0:
    print("2 1\n4 3")
else:
    print("4 3\n2 1")
