rows, cols = [int(x) for x in input().split(" ")]

grid = [
    input().split(" ")
    for _ in range(rows)
]

DIRS = [(-1, 0), (1, 0), (0, 1), (0, -1)]
visited = set()
visited.add((0, 0))
candidates = set()
candidates.add((0, 0))
moves = 0
while True:
    new_candidates = set()
    moves += 1
    for (row, col) in candidates:
        for (dx, dy) in DIRS:
            if (row+dx, col+dy) in visited:
                continue
            visited.add((row+dx, col+dy))
            if row+dx < 0 or col+dy < 0 or row+dx >= rows or col+dy >= cols:
                continue
            if grid[row+dx][col+dy] == "1":
                continue
            if row+dx == rows-1 and col+dy == cols-1:
                print(moves)
                quit()
            new_candidates.add((row+dx, col+dy))
    if len(candidates) == 0:
        break

    candidates = new_candidates
    # print(new_candidates)
    # print(visited)
    # break