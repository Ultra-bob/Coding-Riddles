a, b, x, y = tuple(map(int, input().split(" ")))

print(min((a + x) * 2 + max(b, y)*2, (b + y) * 2 + max(a, x)*2))