from collections import Counter

needle = input()
haystack = input()
needle_len = len(needle)
needle_count = Counter(needle)
seen = set()

hash_state = 0
def needle_hash(c):
    global hash_state
    hash_state *= 31
    hash_state %= 31 * needle_len
    hash_state += ord(c) - 96

for i in range(needle_len):
    needle_hash(haystack[i])

for i in range(len(haystack)-len(needle)+1):
    window = haystack[i:i+needle_len]
    # print(window)
    counts = Counter(window)
    if counts == needle_count:
        needle_hash(window[needle_len-1])
        seen.add(hash_state)
        print(hash_state)

print(len(seen))