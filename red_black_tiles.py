cols, rows = [int(x) for x in input().split(" ")]

grid = [
    input("")
    for _ in range(rows)
]

# print(grid)

traversed = set()

def find_total(row, col):
    if (row, col) in traversed:
        return 0
    traversed.add((row, col))
    # print(row, col)
    if row < 0 or col < 0 or row >= rows or col >= cols:
        return 0
    if grid[row][col] == '#':
        return 0
    return 1 + find_total(row+1, col) + find_total(row-1 ,col) + find_total(row, col+1) + find_total(row, col-1)

for row in range(rows):
    for col in range(cols):
        if grid[row][col] == "@":
            print(find_total(row, col))