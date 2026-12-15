
# Problem 5: Maximum Rolling Assessment Average

def max_average(marks, k):

    # Validate window size
    if k <= 0 or k > len(marks):
        return None

    # Calculate initial window sum
    window_sum = sum(marks[i] for i in range(k))

    max_sum = window_sum

    # Slide the window
    for i in range(k, len(marks)):

        window_sum = window_sum - marks[i - k] + marks[i]

        max_sum = max(max_sum, window_sum)

    return max_sum / k


# Main program

marks = [60, 70, 80, 90, 50, 100, 85]

k = 3

print("Maximum average:", max_average(marks, k))


# Additional test cases

print("Test 1:", max_average([10, 20, 30], 2))

print("Test 2:", max_average([50, 60, 70], 3))

print("Test 3:", max_average([10, 20], 3))

print("Test 4:", max_average([10, 20], 0))
