"""Finite replay checks for the two directions of the reflection-column theorem."""
from itertools import combinations_with_replacement
from collections import Counter

from bm4_native_hardy_check import seed, step
from check_native_word_embeddings import block, copy_step, connect, histories


def replay(word, path):
    for digit in path:
        child = step(word, digit)
        assert child < word
        word = child
    return word


def lift_list(anchor, cap, entries):
    """Each entry is a word strictly below cap, with its path from cap."""
    expected = sum((block(anchor, word) for word, _ in entries), ())
    if not entries:
        return [0] * len(block(anchor, cap))
    previous = cap
    path = []
    i = 0
    while i < len(entries):
        word, target_path = entries[i]
        j = i + 1
        while j < len(entries) and entries[j][0] == word:
            j += 1
        descent = connect(previous, target_path, cap)
        for pos, digit in enumerate(descent):
            copies = j - i + int(j < len(entries)) if pos + 1 == len(descent) else 1
            path.extend(copy_step(anchor, previous, digit, copies))
            previous = step(previous, digit)
        assert previous == word
        i = j
    assert replay(block(anchor, cap), path) == expected
    return path


def check_towers(anchor, counts):
    cap = block(anchor, anchor)
    entries = [(anchor, [0] * len(anchor)), ((), [0] * len(cap))]
    t = (1, 1) + (0,) * (len(anchor[0]) - 2)
    cap_history = 1
    for _ in range(4):
        assert step(anchor + (t,), cap_history) == cap
        above = block(anchor, cap)
        result = []
        for size in range(3):
            for indices in combinations_with_replacement(range(len(entries)), size):
                terms = [entries[i] for i in indices]
                target = sum((block(anchor, w) for w, _ in terms), ())
                digits = lift_list(anchor, cap, terms)
                assert target < above and replay(above, digits) == target
                result.append((target, digits))
                counts["nested list paths"] += 1
        result.sort(reverse=True)
        assert len({w for w, _ in result}) == len(result)
        # Sample three values at the next level, retaining actual witnessed paths.
        entries = [result[0], result[len(result)//2], result[-1]]
        cap, cap_history = above, cap_history + 1


def kb(history):
    return tuple((0, q) for q in history) + ((1, 0),)


def check_tasks(anchor, suffix, counts):
    # mode 0 represents a run in A, mode 1 a suffix run in B.
    def task(b, history):
        return (1, b, history) if b else (0, anchor, ())

    def flatten(tasks):
        return sum((block(anchor, w) if mode else w for mode, w, _ in tasks), ())

    def label(tasks):
        return sorted(((mode, kb(p)) for mode, _, p in tasks), reverse=True)

    states = [[task(suffix, ())]]
    for _ in range(5):
        next_states = []
        for tasks in states:
            if not tasks:
                continue
            mode, w, hist = tasks[-1]
            for digit in range(3):
                v = step(w, digit)
                prefix = tasks[:-1]
                if mode:
                    copies = digit + 1 if w[-1][0] == 0 else 1
                    updated = prefix + [task(v, hist + (digit,))] * copies
                else:
                    updated = prefix + ([(0, v, hist + (digit,))] if v else [])
                assert step(flatten(tasks), digit) == flatten(updated)
                assert label(updated) < label(tasks)
                counts["multiset steps"] += 1
                next_states.append(updated)
        states = next_states


if __name__ == "__main__":
    counts = Counter()
    for h in (2, 3):
        anchor = seed(h)
        check_towers(anchor, counts)
        for suffix in set(histories(anchor, 2, range(3)).values()):
            check_tasks(anchor, suffix, counts)
        t = (1, 1) + (0,) * (h - 2)
        two = (2,) + (0,) * (h - 1)
        for q in range(7):
            assert step(anchor + (t, two), q) == anchor + (t,) * (q + 1)
            counts["limit children"] += 1
    print(dict(counts))
