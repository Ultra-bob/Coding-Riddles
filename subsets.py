n = int(input())

def print_combinations(current, selected):
    if len(selected) == m:
        print(" ".join(map(str, selected)))
        return
    if current > n:
        return
    
    print_combinations(current+1, selected + [current])
    print_combinations(current+1, selected)

m = 1
while m <= n:
    print_combinations(1, [])
    m += 1