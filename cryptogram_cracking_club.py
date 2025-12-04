import re

rle = input()
n = int(input())

lengths = list(map(int, filter(None, re.split("[a-z]", rle))))
# print(lengths)
letters = re.split(r"\d+", rle)
# print(letters)

i = n % sum(lengths)

for length, letter in zip(lengths, letters):
  i -= length
  if i < 0:
    print(letter)
    break