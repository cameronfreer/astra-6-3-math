"""Finite multisets of graded BM4 calls, encoded with one additional binary row.

Words are tuples of equally tall columns, padded within each run. A call
is (natural-number grade, generated word over the lower h rows).
"""

from collections import Counter

from bm4_native_hardy_check import exponent, factors, power, recognize, seed, step


def lift(word, markers):
    if markers < 0:
        raise ValueError("A marker count must be nonnegative.")
    result = []
    for col in word:
        result.append(col + (0,))
        result.extend([tuple(x + 1 for x in col) + (1,)] * markers)
    return tuple(result)


def encode(calls, h):
    if h < 1:
        raise ValueError("At least one lower row is required.")
    grades = {}
    for grade, word in calls:
        if grade < 0 or any(len(col) != h for col in word):
            raise ValueError("Invalid grade or lower word height.")
        if word and recognize(word) is None:
            raise ValueError("Lower word is outside the generated order.")
        grades.setdefault(grade, []).append(word)
    result = []
    for grade in sorted(grades, reverse=True):
        normal = tuple(col for word in sorted(grades[grade], reverse=True)
                       for col in power(word, h))
        result.extend(lift(normal, grade))
    return tuple(result)


def decode(matrix, h):
    """Return the sorted multiset, or raise ValueError for a non-code."""
    if h < 1:
        raise ValueError("At least one lower row is required.")
    groups = {}
    previous = None
    i = 0
    while i < len(matrix):
        anchor = matrix[i]
        if len(anchor) != h + 1 or anchor[-1] != 0 or any(x < 0 for x in anchor):
            raise ValueError("Expected a nonnegative anchor with last entry zero.")
        marker = tuple(x + 1 for x in anchor[:-1]) + (1,)
        j = i + 1
        while j < len(matrix) and matrix[j] == marker:
            j += 1
        grade = j - i - 1
        if previous is not None and grade > previous:
            raise ValueError("The marker counts must weakly decrease.")
        groups.setdefault(grade, []).append(anchor[:-1])
        previous, i = grade, j
    calls = []
    for grade, columns in groups.items():
        word = tuple(columns)
        if recognize(word) is None:
            raise ValueError("A grade component is outside the generated order.")
        calls.extend((grade, exponent(term)) for term in factors(word))
    return tuple(calls)


def call_step(calls, h, digit):
    """Reduce the least pending call. A rollover at grade zero terminates that call."""
    if not calls or digit < 0 or h < 1:
        raise ValueError("Expected a call, a nonnegative digit and a positive height.")
    ordered = sorted(calls, reverse=True)
    grade, word = ordered.pop()
    if word:
        child = (grade, step(word, digit))
    elif grade:
        diagonal = tuple((i,) * h for i in range(digit + 1))
        child = (grade - 1, diagonal)
    else:
        return tuple(ordered)
    return tuple(ordered) + (child,) * (digit + 1)


def descent(source, target):
    """A digit path between two generated, equally padded, strictly ordered words."""
    if not target < source:
        raise ValueError("Expected a strictly smaller target.")
    width = len(target)
    h = len(source[0])
    word, path = source, []
    # Each round lowers a column at its first mismatch or extends the
    # matching prefix. The first width columns have entries at most width.
    for _ in range(2 + width * (width + 1) ** h):
        if word[:width] == target:
            return tuple(path + [0] * (len(word) - width))
        if word < target:
            break
        i = next(i for i, (a, b) in enumerate(zip(word, target)) if a != b)
        path.extend([0] * (len(word) - i - 1))
        path.append(width + 1)
        word = step(word[:i + 1], width + 1)
    raise ValueError("No path certified. Check generation and common padding.")


def replay(word, path):
    for digit in path:
        child = step(word, digit)
        if child == word:
            raise ValueError("Stationary edge in a strict path.")
        word = child
    return word


def clock_events(h, x):
    """Yield (time, selected word, multiplicity processed) after the fixed reset."""
    if h < 1 or x < 0:
        raise ValueError("Expected positive height and a natural input.")
    pending = Counter({seed(h): 2})
    time = 0
    while pending:
        word = min(pending)
        # Every empty call takes one transition, independent of its digit.
        count = 1 if word else pending[word]
        yield time, word, count
        pending[word] -= count
        if not pending[word]:
            del pending[word]
        if word:
            digit = x + time
            pending[step(word, digit)] += digit + 1
        time += count


def clock(h, x):
    time = 0
    for start, _, count in clock_events(h, x):
        time = start + count
    return time
