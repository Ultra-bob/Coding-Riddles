input()
mountains = list(map(int, input().split(" ")))
n = len(mountains)

# smallest[i] is the least asymmetric crop at that i
smallest = [500000] * n
smallest[0] = 0

for mid in range(1, n):
    print(f"{mid=}")
    acc = 0
    for i in range(1, min(mid, n-mid-1)+1):
        acc += abs(mountains[mid+i] - mountains[mid-i])
        print(f"{i=} {acc=}")
        if smallest[i] > acc:
            smallest[i] = acc

print(smallest)