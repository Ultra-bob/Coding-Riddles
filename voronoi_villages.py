n = int(input())

villages = []

for i in range(n):
    villages.append(int(input()))

villages.sort()

smallest_size = int(1e20)

# print(villages)

for i in range(1, n-1):
    smallest_size = min((villages[i+1] - villages[i-1])/2, smallest_size)

print(smallest_size)