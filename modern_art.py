width = int(input(""))
height = int(input(""))
num_strokes = int(input(""))

rows = [0] * width
columns = [0] * height

for stroke in range(num_strokes):
    target, number = input("").split(" ")

    number = int(number) - 1

    if target == "C":
        columns[number] += 1
    else:
        rows[number] += 1

# print(rows)
# print(columns)

total = 0
for i in range(width):
    for j in range(height):
        if (rows[i] + columns[j]) % 2 != 0:
            total += 1

print(total)