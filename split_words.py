#!/usr/bin/env python3

import os
import sys
import string

# Path to the Unix words file (may vary by system)
WORDS_FILE = "/usr/share/dict/words"

def load_dictionary(path=WORDS_FILE):
    """Load words into a set, normalized to lowercase and stripped of punctuation."""
    if not os.path.exists(path):
        raise FileNotFoundError(f"Dictionary file not found: {path}")
    word_set = set()
    with open(path, "r", encoding="utf-8", errors="ignore") as f:
        for line in f:
            w = line.strip().lower()
            if w and all(ch in string.ascii_lowercase for ch in w):
                word_set.add(w)
    return word_set

def greedy_segment(s, dictionary):
    """
    Greedy left-to-right segmentation:
    At each step, choose the longest word starting at the current index that is in the dictionary.
    If none is found, take the single character as a 'word' and continue.
    """
    s = s.lower()
    n = len(s)
    i = 0
    result = []

    while i < n:
        # Try longest possible word from position i
        best = None
        # Limit search to remaining substring
        for j in range(n, i, -1):  # from n down to i+1
            candidate = s[i:j]
            if candidate in dictionary:
                best = candidate
                break

        if best is None:
            # No word found; fallback: take single char
            best = s[i:i+1]

        result.append(best)
        i += len(best)

    return " ".join(result)



input_string = "I need to confirm it but a comment said that if you flip the image the Belgium location works".replace(" ", "")
dictionary = load_dictionary()
segmented = greedy_segment(input_string, dictionary)
print(segmented)

