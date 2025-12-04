from collections import Counter

a_count = Counter(input())
b_count = Counter(input())

del a_count["*"]
wildcards = b_count["*"]
del b_count["*"]

differences = (a_count - b_count).total()

if differences - wildcards == 0:
  print("A")
else:
  print("N")