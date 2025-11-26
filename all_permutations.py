n = int(input())

def permutations(chosen):
  if len(chosen) >= n:
    print(" ".join(map(str, chosen)))
    return
  
  for i in range(1, n+1):
    if i not in chosen:
      permutations(chosen + [i])

permutations([])