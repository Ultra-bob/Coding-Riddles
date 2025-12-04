n = int(input())
magnets = input()

# IIIUUU -> 2; n = 3
# UIUIUI -> 1; n = 3
# IIUUIIUU -> 2; n = 4
# IIUUIU -> 1; n = 3
# IUIIUIUU -> 1; n = 4

for i in range(len(magnets)-1):
    if magnets[i] == "I" and magnets[i+1] == "U":
        n -= 1

print(n)