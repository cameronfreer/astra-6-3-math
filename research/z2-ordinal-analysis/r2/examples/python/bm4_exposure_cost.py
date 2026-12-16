"""Exact costs for exposing a row ancestor. Compare predictions to native BM4."""

from itertools import product
from math import comb

from bm4_native_hardy_check import seed, step
from bm4_parent_forests import parents, pivot


def chart(forest, c, elementary):
    """Entry [j][k] is the weight of the pointer suffix at column j, row k."""
    h = len(forest[c])
    table = []
    for column in forest[:c + 1]:
        suffix = [0] * (h + 1)
        for row in reversed(range(h)):
            a = column[row]
            suffix[row] = suffix[row + 1]
            if a >= 0:
                weight = 2 * (c - a) if elementary else 1
                suffix[row] += weight + table[a][row]
        table.append(suffix)
    return table


def check(matrix):
    f = parents(matrix)
    comparisons = 0
    for c in range(1, len(f)):
        counts, costs = (chart(f, c, flag) for flag in (False, True))
        expected = {}
        for row, a in enumerate(f[c]):
            while a >= 0:
                expected[row, a] = (
                    counts[c][row] - counts[a][row] - 1,
                    len(f) - c - 1 + costs[c][row] - costs[a][row] - 2*(c-a) + 1,
                )
                a = f[a][row]
        word = matrix
        moves = misses = 0
        while expected:
            while len(word) > c + 1:
                word = step(word, 0)
                moves += 1
            target = pivot(parents(word))
            if target[0] < 0:
                raise AssertionError("Native search exhausted before an advertised ancestor")
            if target in expected:
                assert expected.pop(target) == (misses, moves + 1)
                comparisons += 1
            word = step(word, 2)
            misses += 1
            moves += 1
    return comparisons


def main():
    words = set()
    for h in range(1, 5):
        for digits in product(range(4), repeat=4):
            word = seed(h)
            for digit in digits:
                if len(word) > 12:
                    break
                words.add(word)
                word = step(word, digit)
    comparisons = sum(check(word) for word in words if word)
    for h in range(1, 5):
        for c in range(1, 7):
            matrix = tuple((j,) * h for j in range(c+1))
            f = parents(matrix)
            counts = chart(f, c, False)
            for r in range(h):
                assert counts[c][r] - counts[0][r] - 1 == comb(c+h-r, h-r) - 2
            comparisons += check(matrix)
    example = parents(tuple((j,) * 3 for j in range(5)))
    elementary = chart(example, 4, True)
    print(f"{len(words)} generated words; {comparisons} target comparisons")
    print("c=4, h=3, r=0, b=0:", 33, "preparations,",
          elementary[4][0] - 8 + 1, "elementary moves through invocation")


if __name__ == "__main__":
    main()
