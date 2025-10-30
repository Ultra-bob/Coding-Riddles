# 14 = 4*1 + 5*2
# 20 = 4*5, 5*4
# 40 = 4*10, 5*8, 4*5, 5*10

n = int(input())
count = 0
for fours in range(0, n//4+1):
    if (n - fours*4) / 5 % 1 == 0:
        count += 1

print(count)