"""Check the one-row comparison games against the project's BM4 expansion."""

from functools import cache
from bm4_native_hardy_check import seed, step


def word(text):
    return tuple((int(c),) for c in text)


def normalize(matrix):
    height = max((j + 1 for col in matrix for j, x in enumerate(col) if x),
                 default=0)
    return tuple(col[:height] for col in matrix)


def require_change(matrix, digit):
    child = step(matrix, digit)
    assert child != matrix
    return child


def check_pivots():
    matrix = seed(2)
    for digit, expected in ((2, "012"), (1, "011"), (1, "0101")):
        matrix = require_change(matrix, digit)
        assert normalize(matrix) == normalize(word(expected))
    for digit in range(17):
        assert step(word("0101"), digit) == word("01" + "0" * (digit + 1))
        assert step(word("01"), digit) == word("0" * (digit + 1))


def check_delays():
    plays = 0
    for delay in range(12):
        for halt in range(15):
            matrix = require_change(word("0101"), delay)
            for _ in range(delay):
                matrix = require_change(matrix, 0)
            matrix = require_change(matrix, 0)  # time announcement
            assert matrix == word("01")
            for i in range(halt):
                matrix = require_change(matrix, halt if i == 0 else 0)
            plays += 1
    for trailers in range(7):
        for reply in range(9):
            matrix = word("01" + "0" * trailers)
            for _ in range(trailers):
                matrix = require_change(matrix, 4)
            matrix = require_change(matrix, reply)
            for halt in range(12):
                result = matrix
                for _ in range(halt + 1):
                    if not result:
                        break
                    result = require_change(result, 0)
                else:
                    assert halt <= reply
                    continue
                assert halt > reply
    return plays


@cache
def trees(depth):
    if depth == 0:
        return ((),)
    options = (None,) + trees(depth - 1)
    return tuple((left, right) for left in options for right in options)


@cache
def tree_rank(tree):
    return max((1 + tree_rank(c) for c in tree if c is not None), default=0)


def native_children(matrix, cutoff):
    return {step(matrix, q) for q in range(cutoff + 1)} - {matrix}


@cache
def native_rank(matrix, cutoff):
    return max((1 + native_rank(c, cutoff) for c in native_children(matrix, cutoff)),
               default=0)


@cache
def less(tree, matrix, cutoff):
    return any(weak(c, matrix, cutoff) for c in tree if c is not None)


@cache
def weak(tree, matrix, cutoff):
    return all(less(tree, c, cutoff) for c in native_children(matrix, cutoff))


def check_cut_recursion():
    cases = 0
    for cutoff in range(4):
        for text in ("", "0", "00", "01", "010", "0101"):
            matrix = word(text)
            position = native_rank(matrix, cutoff)
            for tree in trees(3):
                rank = tree_rank(tree)
                assert less(tree, matrix, cutoff) == (position < rank)
                assert weak(tree, matrix, cutoff) == (position <= rank)
                cases += 1
    return cases


if __name__ == "__main__":
    check_pivots()
    print(f"{check_delays()} delayed halting plays verified")
    print(f"{check_cut_recursion()} bounded-digit rank comparisons verified")
