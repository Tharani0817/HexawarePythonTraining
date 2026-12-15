def hash_index(key, size):
    return key % size

for key in [11, 16, 22, 9, -3]:
    print(key, "->", hash_index(key, 5))


def string_index(text, size):
    h = 0

    for ch in text:
        h = (h * 31 + ord(ch)) % size

    return h

print(string_index("CAT", 11))
print(string_index("DOG", 11))