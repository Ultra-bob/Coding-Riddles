from math import sqrt, floor, ceil

start = int(input())
end = int(input())

size = sqrt(end - start)

grid = [[0 for _ in range(floor(size))] for _ in range(ceil(size))]



for row in grid:
  print(" ".join(map(str, row)))