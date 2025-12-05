j = int(input())
a = int(input())

table = {
    "S": 1,
    "M": 2,
    "L": 3
}

sizes = [table[input()] for _ in range(j)]

satisfied = 0

for i in range(a):
    size, number = input().split(" ")
    number = int(number)-1
    if number >= j:
        continue
    if sizes[number] >= table[size]:
        sizes[number] = 0
        satisfied += 1

print(satisfied)