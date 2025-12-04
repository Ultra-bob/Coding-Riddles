n = int(input())
for _ in range(n):
  subject_count = int(input())
  verb_count = int(input())
  object_count = int(input())
  subjects = [input() for _ in range(subject_count)]
  verbs = [input() for _ in range(verb_count)]
  objects = [input() for _ in range(object_count)]

  for subject in subjects:
    for verb in verbs:
      for obj in objects:
        print(subject, verb, obj + ".")
