"""Exact finite decision depths for the copy-address observable on zero columns.

There are two continuation replies, selecting copy 0 or 1, and two
immediate bit replies. Each continuation makes a native deletion.
The minimization may query coordinates in any order, including lookahead.
"""
from functools import cache
from itertools import product


def finite_observable(answers, depth):
    address = 0
    for _ in range(depth):
        reply = answers[address]
        if reply < 2:
            return reply
        address = 2 * address + 1 + (reply - 2)
    return 0


def minimum_depth(depth):
    coordinates = 2**depth - 1
    assignments = 4**coordinates
    replies = [[0] * 4 for _ in range(coordinates)]
    ones = 0
    for index, values in enumerate(product(range(4), repeat=coordinates)):
        bit = 1 << index
        for coordinate, value in enumerate(values):
            replies[coordinate][value] |= bit
        if finite_observable(values, depth):
            ones |= bit

    @cache
    def decidable(live, budget):
        if live & ones in (0, live):
            return True
        if not budget:
            return False
        for partition in replies:
            branches = [live & part for part in partition]
            if live in branches:
                continue
            if all(decidable(branch, budget - 1) for branch in branches if branch):
                return True
        return False

    full = (1 << assignments) - 1
    for budget in range(coordinates + 1):
        if decidable(full, budget):
            return budget, assignments
    raise AssertionError("Reading every coordinate must determine the result")


if __name__ == "__main__":
    for width in range(4):
        result, count = minimum_depth(width)
        assert result == width
        print(f"{width} zero columns: minimum {result} queries on {count} oracles")
