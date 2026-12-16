"""Finite checks of the fresh-query map and the frozen comparison assignment."""
from itertools import permutations, product

from bm4_native_hardy_check import step


def check_comparisons():
    cases = 0
    for length in range(1, 9):
        for values in permutations(range(length)):
            keys = {}
            times = {}
            for i, value in enumerate(values):
                slot = 1 << (length - 1 - i)
                keys[value] = slot + sum(bit for old, bit in times.items() if old < value)
                times[value] = slot
            assert [keys[x] for x in range(length)] == sorted(keys.values())
            assert len(set(keys.values())) == length
            cases += 1
    return cases


def fresh_request_trace(matrix, digits):
    """Size-only dovetail, restarting its oracle-clock simulation with each time bound.

    None marks the base prefix. Stop on the first reply to the last fresh index.
    Exhaustion at an earlier point rejects the proposed changed expansion history.
    """
    if not digits:
        return (None,)
    events = [None]
    for allowance in range(1, len(digits) + 1):
        word = matrix
        for i in range(allowance):
            if not word:
                return None
            events.append((i, digits[i]))
            if i == len(digits) - 1:
                return tuple(events)
            word = step(word, digits[i])
    raise AssertionError("the last fresh request was skipped")


def check_clock_embeddings():
    cases = 0
    for m in range(1, 5):
        root = tuple((i, i) for i in range(m + 1))
        for depth in range(1, 5):
            for digits in product(range(3), repeat=depth):
                word = root
                for q in digits[:-1]:
                    if not word:
                        break
                    word = step(word, q)
                trace = fresh_request_trace(root, digits)
                assert (trace is not None) == bool(word)
                if trace:
                    parent = fresh_request_trace(root, digits[:-1])
                    assert len(parent) < len(trace)
                    assert parent == trace[:len(parent)]
                    assert trace[-1] == (depth - 1, digits[-1])
                    cases += 1
    return cases


if __name__ == "__main__":
    print("orderings checked:", check_comparisons())
    print("strict expansions embedded:", check_clock_embeddings())
