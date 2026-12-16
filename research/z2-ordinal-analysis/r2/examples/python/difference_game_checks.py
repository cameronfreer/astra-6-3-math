"""Exhaustive checks of the departure rule and the nonroot ranking convention."""

from functools import cache
from itertools import product


def check_games():
    # Two moves, four leaves. An arbitrary subset of the four leaves codes
    # each payoff test. This includes tests that are not nested.
    profiles = 0
    checks = 0
    for level in range(1, 4):
        for masks in product(range(16), repeat=level):
            outcomes = [
                next((i for i, mask in enumerate(masks) if not (mask >> leaf) & 1),
                     level) % 2
                for leaf in range(4)
            ]
            first_wins = any(all(outcomes[2 * a + b] for b in range(2))
                             for a in range(2))
            possible = set()
            for side in (0, 1):
                for strategy in product(range(2), repeat=1 if side else 2):
                    if side:
                        reachable = {2 * strategy[0] + b for b in range(2)}
                    else:
                        reachable = {2 * a + strategy[a] for a in range(2)}
                    semantic = all(outcomes[leaf] == side for leaf in reachable)
                    valid = True
                    for leaf, result in enumerate(outcomes):
                        if result == side:
                            continue
                        moves = divmod(leaf, 2)
                        if not any(t % 2 != side and
                                   moves[t] != strategy[0 if t == 0 else moves[0]]
                                   for t in range(2)):
                            valid = False
                    assert semantic == valid
                    checks += 1
                    if valid:
                        possible.add(side)
            assert possible == {int(first_wins)}
            profiles += 1
    return profiles, checks


@cache
def trees(depth):
    if depth == 0:
        return ((),)
    smaller = (None,) + trees(depth - 1)
    return tuple((left, right) for left in smaller for right in smaller)


def children(tree):
    return (child for child in tree if child is not None)


@cache
def rank(tree):
    return max((1 + rank(child) for child in children(tree)), default=0)


@cache
def can_label_nonroot(tree, available):
    return all(any(can_label_nonroot(child, label) for label in range(available))
               for child in children(tree))


if __name__ == "__main__":
    profiles, checks = check_games()
    cases = trees(3)
    for tree in cases:
        assert next(k for k in range(4) if can_label_nonroot(tree, k)) == rank(tree)
    print(f"{profiles} payoff profiles, {checks} candidate strategies, "
          f"{len(cases)} binary trees verified")
