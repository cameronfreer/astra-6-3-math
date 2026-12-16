"""Replay the native one-height reset and initialization using the BM4 rule."""

from collections import Counter

from bm4_native_hardy_check import seed, shift, step


class History:
    def __init__(self, word):
        self.word = word
        self.digits = []

    def move(self, digit):
        child = step(self.word, digit)
        assert child < self.word, (self.word, digit, child)
        self.word = child
        self.digits.append(digit)

    def truncate(self, width):
        assert 0 <= width <= len(self.word)
        while len(self.word) > width:
            self.move(0)


def copy_prefix(history, prefix, counts):
    """Turn a rooted prefix followed by a positive column into two copies."""
    width = len(prefix)
    history.truncate(width + 1)
    assert history.word[:width] == prefix and history.word[-1][0] > 0
    height = len(prefix[0])
    maximum = max(max(column) for column in history.word)
    for _ in range((maximum + 1) ** height):
        previous = history.word[-1]
        history.move(1)
        if history.word == prefix * 2:
            return
        history.truncate(width + 1)
        column = history.word[-1]
        assert history.word[:width] == prefix
        assert column[0] > 0 and column < previous and max(column) <= maximum
        counts['protected column decreases'] += 1
    raise AssertionError('The protected column exhausted its finite grid.')


def check_reset(budget, outer, digit, counts):
    """Build the digit witness from D_K(A) to D_K(A[q]) K."""
    source = budget + shift(outer, 1)
    history = History(source)
    child = step(outer, digit)
    prefix = budget + shift(child, 1)
    if outer[-1][0] == 0:
        assert not any(outer[-1])
        history.move(1)
        assert history.word == prefix * 2
        counts['zero-column resets'] += 1
    else:
        history.move(digit + 1)
        assert history.word == budget + shift(step(outer, digit + 1), 1)
        copy_prefix(history, prefix, counts)
        counts['positive-column resets'] += 1
    history.truncate(len(prefix) + len(budget))
    assert history.word == prefix + budget
    counts['reset digits'] += len(history.digits)


def check_initialization(height, copies, counts):
    """Start at s_(h+1) and reach D_S(S^copies) S, retaining padding."""
    history = History(seed(height + 1))
    budget = tuple(col + (0,) for col in seed(height))
    marker = ((1, 1) + (0,) * (height - 1),)
    history.move(2)
    assert history.word == budget + ((2,) * height + (0,),)
    for _ in range(3 ** height):
        if history.word == budget + marker:
            break
        previous = history.word[-1]
        history.move(1)
        history.truncate(3)
        assert history.word[:2] == budget and history.word[-1] < previous
    assert history.word == budget + marker
    history.move(2)
    assert history.word == budget + shift(budget, 1) + shift(budget, 2)
    history.move(0)
    history.move(copies)
    assert history.word == budget + shift(budget, 1) * (copies + 1)
    prefix = budget + shift(budget, 1) * copies
    copy_prefix(history, prefix, counts)
    history.truncate(len(prefix) + len(budget))
    assert history.word == prefix + budget
    counts['initializations'] += 1
    counts['initialization digits'] += len(history.digits)


def check_height_one(counts):
    for first in range(24):
        history = History(seed(1))
        history.move(first)
        assert history.word == ((0,),) * (first + 1)
        for time in range(1, first + 2):
            history.move((time + first) % 5)
        assert history.word == () and len(history.digits) == first + 2
        assert step(history.word, 3) == history.word
        counts['height-one clocks'] += 1


def main():
    counts = Counter()
    check_height_one(counts)
    for height in range(2, 6):
        for copies in (0, 1, 2, 7, 17):
            check_initialization(height, copies, counts)
    for height in range(1, 5):
        budget = seed(height)
        frontier = {budget}
        seen = set()
        for _ in range(5):
            next_frontier = set()
            for outer in sorted(frontier - seen):
                seen.add(outer)
                if not outer:
                    continue
                for digit in range(4):
                    check_reset(budget, outer, digit, counts)
                    child = step(outer, digit)
                    if len(child) <= 16:
                        next_frontier.add(child)
            frontier = next_frontier
    for label, count in sorted(counts.items()):
        print(f'{label}: {count}')


if __name__ == '__main__':
    main()
