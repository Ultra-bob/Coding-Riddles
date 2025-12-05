from heapq import heappush, heappop

heap = []

for i in range(int(input())):
    match input().split(" "):
        case ["1", n]:
            heappush(heap, int(n))
        case ["2"]:
            if len(heap) == 0:
                print("NONONO")
            else:
                print(heappop(heap))