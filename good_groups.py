must_be_together = {}
for i in range(int(input())):
    a, b = input().split(" ")
    must_be_together[a] = (must_be_together.get(a) or list()) + [b]
    # must_be_together[b] = a

must_be_apart = {}
for i in range(int(input())):
    a, b = input().split(" ")
    must_be_apart[a] = (must_be_apart.get(a) or list()) + [b]
    # must_be_apart[b] = a
    
violations = 0
print(must_be_together)
print(must_be_apart)

for i in range(int(input())):
    group = tuple(input().split(" "))
    for member in group:
        for must_be_with in must_be_together.get(member) or []:
            if must_be_with not in group:
                # print(f"VIOLATION: {member} must be with {must_be_with}")
                violations += 1
        for must_not_be_with in must_be_apart.get(member) or []:
            if must_not_be_with in group:
                # print(f"VIOLATION: {member} must not be with {must_not_be_with}")
                violations += 1

print(violations)