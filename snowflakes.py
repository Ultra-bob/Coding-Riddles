num = int(input())

snowflakes = {}

for i in range(num):
    snowflake = sum(int(x) for x in input().split(" "))
    if snowflake in snowflakes:
        print("Twin snowflakes found.")
        quit()
    
    snowflakes[snowflake] = True

print("No two snowflakes are alike.")