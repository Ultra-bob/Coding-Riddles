def merge(a: list[int], b: list[int]) -> list[int]:
    out = []
    i = 0
    j = 0
    len_a, len_b = len(a), len(b)

    while i < len_a and j < len_b:
        if a[i] < b[j]:
            out.append(a[i])
            i += 1
        else:
            out.append(b[j])
            j += 1

    if i < len_a:
        out.extend(a[i:])
    if j < len_b:
        out.extend(b[j:])

    return out

def merge_sort(l: list[int]):
    if len(l) == 1:
        return l
    
    a = merge_sort(l[len(l)//2:])
    b = merge_sort(l[:len(l)//2])
    return merge(a, b)

n = int(input())
print(" ".join(map(str, merge_sort(list(map(int, input().strip().split(" ")))))))