
# Problem 4: Find a Pair using Two Pointers

def find_pair(scores, target):

    left = 0
    right = len(scores) - 1

    while left < right:

        total = scores[left] + scores[right]

        if total == target:
            return scores[left], scores[right]

        elif total < target:
            left += 1

        else:
            right -= 1

    return None


# Main program

scores = [20, 30, 40, 50, 60, 70, 80]

target = 90

result = find_pair(scores, target)

print("Pair:", result)


# Additional test cases

print("Test 1:", find_pair([20, 30, 40], 60))

print("Test 2:", find_pair([10, 20, 30], 100))

print("Test 3:", find_pair([45, 45], 90))

print("Test 4:", find_pair([], 90))
