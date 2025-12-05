n = int(input())
r1 = tuple((x == "1" for x in input().split(" ")))
r2 = tuple((x == "1" for x in input().split(" ")))

paint = 0

for i in range(n):
    if r1[i] == True:
        paint += 3
        if i > 0 and r1[i-1] == True:
            paint -= 1
        if i < n-1 and r1[i+1] == True:
            paint -= 1
        if i % 2 == 0 and r2[i] == True:
            paint -= 1
    if r2[i] == True:
        paint += 3
        if i > 0 and r2[i-1] == True:
            paint -= 1
        if i < n-1 and r2[i+1] == True:
            paint -= 1
        if i % 2 == 0 and r1[i] == True:
            paint -= 1

print(paint)
