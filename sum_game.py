n = int(input())

r1 = map(int, input().split(" "))
r2 = map(int, input().split(" "))

total1 = 0
total2 = 0
largest_same = 0

for i in range(n):
    total1 += next(r1)
    total2 += next(r2)
    if total1 == total2:
        largest_same = i+1

print(largest_same)