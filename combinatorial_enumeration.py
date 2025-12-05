n, m = tuple(map(int, input().split(" ")))

def print_combinations(current, selected):
    if len(selected) == m:
        print(" ".join(map(str, selected)))
        return
    if current > n:
        return
    
    print_combinations(current+1, selected + [current])
    print_combinations(current+1, selected)

print_combinations(1, [])