"""Finite checks for Appendices E and G. Only the Python standard library is used.

A network is a tuple of columns. A column at j has j integer entries,
one from each i < j. 0 means blank. The letters of a table are 1..s.
The example uses 1,2,3 for p,q,r. Run 'python networks.py --help'.
"""
from __future__ import annotations

import argparse
from collections import Counter
from itertools import accumulate, product
from typing import NamedTuple


class Table(NamedTuple):
    size: int
    plain: frozenset[tuple[int, int]]
    marked: frozenset[tuple[int, int]]


class Tests(NamedTuple):
    weak: set[tuple[int, int]]
    strict: set[tuple[int, int]]
    weight: dict[int, int]  # safe letters only, with the blank at weight zero


State = tuple[tuple[int, ...], ...]


def require(p, msg):
    if not p:
        raise ValueError(msg)


def table(s, plain=(), marked=()):
    require(type(s) is int and s >= 0, "Invalid alphabet size")
    for a, b in (*plain, *marked):
        require(1 <= a <= s and 1 <= b <= s, "Arc outside the alphabet")
    return Table(s, frozenset(plain), frozenset(marked))


def validate(d, g):
    for j, c in enumerate(g):
        require(len(c) == j, "Wrong column width")
        require(all(type(a) is int and 0 <= a <= d.size for a in c), "Invalid letter")


def tests(d):
    letters = range(1, d.size+1)
    weak = set(d.plain | d.marked) | {(a, a) for a in letters}
    for v in letters:
        weak.update((a, b) for a in letters if (a, v) in weak
                    for b in letters if (v, b) in weak)
    strict = {(a, b) for a in letters for b in letters
              if any((a, u) in weak and (v, b) in weak for u, v in d.marked)}
    good = {a for a in letters if not any((a, v) in weak and (v, v) in strict
                                           for v in letters)}
    # k rounds find the greatest weights realized by chains with up to k steps.
    weight = {0: 0, **{a: 1 for a in good}}
    for _ in letters:
        weight = {0: 0, **{a: 1 + max((weight[b] for b in good if (a, b) in strict),
                                      default=0) for a in good}}
    return Tests(weak, strict, weight)


def height(d, g):
    """None means that some present letter can reach a marked closed walk."""
    validate(d, g)
    r = tests(d)
    active = {v for col in g for v in col}
    if not active <= r.weight.keys():
        return None
    return max((r.weight[a] for a in active), default=0)


def columns(m, flat):
    return tuple(tuple(flat[j*(j-1)//2:j*(j+1)//2]) for j in range(m))


def complete(m, h):
    return tuple((h,)*j for j in range(m))


def change(g, f):
    return tuple(tuple(f[a] for a in col) for col in g)


def old_indices(b, pivot, digit):
    # List the original vertex and copy number. A prefix vertex has tag -1.
    if not digit:
        return [(x, -1) for x in range(b)]
    return ([(x, -1) for x in range(pivot)] +
            [(x, i) for i in range(digit+1) for x in range(pivot, b)])


def replies(s, r, g, pivot, digit):
    """Enumerate all choices of letters. A deletion uses pivot=None and digit=0."""
    b = len(g)-1
    require(b >= 0, "Terminal network")
    require((digit == 0 and pivot is None) or
            (digit > 0 and pivot is not None and 0 <= pivot < b and g[b][pivot]),
            "Illegal pivot or digit")
    origins = old_indices(b, pivot, digit)
    choices = []
    for j, (y, c) in enumerate(origins):
        for x, a in origins[:j]:
            if a == -1 or a == c:
                options = [z for z in range(1, s+1) if (g[y][x], z) in r.weak]
            else:
                options = [z for z in range(1, s+1)
                           if (g[b][pivot], z) in r.strict and (g[b][x], z) in r.weak
                           and (y == pivot or (g[y][pivot], z) in r.weak)]
            choices.append([0, *options])
    for values in product(*choices):
        yield columns(len(origins), values)


def triangle(x, pivot, digit, k=0):
    """The scalar minimum rule, implemented by concatenating columns."""
    if digit == 0:
        return x[:-1]
    b = len(x)-1
    require(0 <= pivot < b and 0 <= k < x[b][pivot], "Illegal scalar threshold")
    out = list(x[:pivot])
    for copy in range(digit+1):
        for y in range(pivot, b):
            cross = tuple(min(k, x[b][i], k if y == pivot else x[y][pivot])
                          for i in range(pivot, b))
            out.append(x[y][:pivot] + cross*copy + x[y][pivot:])
    return tuple(out)


def greedy(x, budget):
    if not x:
        return x
    top = max(x[-1], default=0)
    if not top or not budget:
        return x[:-1]
    a = max(i for i, v in enumerate(x[-1]) if v == top)
    return triangle(x, a, budget, top-1)


def check_paths(d, r):
    """Compare transitive closure with literal search on (letter, seen-mark)."""
    letters = range(1, d.size+1)
    for x in letters:
        todo = [(x, False)]
        seen = set()
        while todo:
            u, bit = todo.pop()
            if (u, bit) in seen:
                continue
            seen.add((u, bit))
            for marked, arcs in [(False, d.plain), (True, d.marked)]:
                todo.extend((v, bit or marked) for y, v in arcs if y == u)
        for y in letters:
            require(((x, y) in r.weak) == any(t == y for t, _ in seen), "Wrong weak test")
            require(((x, y) in r.strict) == ((y, True) in seen), "Wrong charged test")


def chain(r, start):
    choose = {0: 0}
    a = start
    while a:
        w = r.weight[a]
        choose[w] = a
        if w == 1:
            break
        a = min(b for b in r.weight if r.weight[b] == w-1 and (a, b) in r.strict)
    return choose


def starts(s, m):
    for flat in product(range(s+1), repeat=m*(m-1)//2):
        yield columns(m, flat)


def options(g, maximum):
    if g:
        yield None, 0
        for v in range(1, maximum+1):
            for i, letter in enumerate(g[-1]):
                if letter:
                    yield i, v


def brute(s, r, m, x, limit):
    """Actual breadth-first search. Keep every nonempty state at each time."""
    front = {g for w in range(1, m+1) for g in starts(s, w)}
    for t in range(limit+1):
        if not front:
            return t
        if t == limit:
            return None
        front = {f for g in front for a, v in options(g, x+t)
                 for f in replies(s, r, g, a, v) if f}


def scalar_time(h, m, x, limit):
    state = complete(m, h)
    for t in range(limit+1):
        if not state:
            return t
        if t != limit:
            state = greedy(state, x+t)
    return None


def deadlines(s, r, m, h, stats):
    start = {g for w in range(1, m+1) for g in starts(s, w)}
    for l in range(5):
        for budgets in product(range(2), repeat=l):
            front = start
            for limit in budgets:
                front = {f for g in front for a, v in options(g, limit)
                         for f in replies(s, r, g, a, v) if f}
            envelope = tuple(accumulate(budgets, max))
            state = complete(m, h)
            for v in envelope:
                state = greedy(state, v)
            require(not front or state, "Running maximum comparison failed")
            stats["envelopes"] += 1
            if budgets == envelope:
                require(bool(state) == bool(front), "Monotone schedule comparison failed")
                stats["increasing_or_constant"] += 1


def falling():
    """An exact count at the decreasing budgets (1,0,0,0)."""
    r = tests(table(1))
    g = large = small = complete(3, 1)
    counts = []
    for a, v in [(0, 1), (None, 0), (None, 0), (None, 0)]:
        small = greedy(small, v)
        large = triangle(g, a, v, 0)
        require(large in replies(1, r, g, a, v), "Missing noncanonical reply")
        g = large
        counts.append((len(small), len(large)))
    require(counts == [(3, 4), (2, 3), (1, 2), (0, 1)], "Budget control failed")
    print("At budgets 1,0,0,0 the widths (canonical, other) are", counts)


def free_image(g, a, v, result):
    """For a legal line move, recover its free index data, or reject it."""
    if not g:
        return None
    if v == 0:
        return (0, 0, 0) if a is None and result == g[:-1] else None
    b = len(g)-1
    if a is None or not 0 <= a < b or v < 0 or len(result) != b+(b-a)*v:
        return None
    k = result[b][a]
    if not 0 <= k < g[b][a] or result != triangle(g, a, v, k):
        return None
    return v, a, k


def line_move(g, a, v, result):
    """Independent local tests on the line. Avoid expanding every possible reply."""
    b = len(g)-1
    vertices = old_indices(b, a, v)
    if len(result) != len(vertices):
        return False
    for j, (y, q) in enumerate(vertices):
        for i, (x, p) in enumerate(vertices[:j]):
            z = result[j][i]
            if not z:
                continue
            if p == -1 or p == q:
                if z > g[y][x]:
                    return False
            elif (z >= g[b][a] or z > g[b][x] or (y != a and z > g[y][a])):
                return False
    return True


def first_differences(stats):
    for m in range(5):
        for g in starts(3, m):
            stats["free_starts"] += 1
            last = None
            for a, v in options(g, 3):
                for k in range(g[-1][a] if v else 1):
                    out = triangle(g, a, v, k)
                    require(line_move(g, a, v, out), "Line rule violated")
                    idx = (v, 0 if a is None else a, k)
                    require(free_image(g, a, v, out) == idx, "Free move not recovered")
                    choice = idx[:2] + (out,)
                    require(last is None or last < choice, "Reversed first difference")
                    if k > 0:
                        pairs = [(i, j) for j, col in enumerate(out) for i in range(len(col))]
                        first = next((i, j) for i, j in pairs if last[2][j][i] != out[j][i])
                        require(first == (a, m-1), "First split is not the pair of heads")
                        stats["threshold_splits"] += 1
                    last = choice
                    stats["free_choices"] += 1
    # The second head alone is not enough. Erasing a different crossing
    # can be legal on the line but fail the replay of the complete free step.
    g = complete(2, 2)
    other = ((), (1,), (0, 1))
    d = table(2, marked=((2, 1),))
    require(other in replies(2, tests(d), g, 0, 2), "Missing off-image reply")
    require(free_image(g, 0, 2, other) is None, "Accepted an erased crossing")


def exhaustive():
    stats = Counter()
    first_differences(stats)
    for s in range(3):
        letters = range(1, s+1)
        pairs = list(product(letters, repeat=2))
        for bits in product(range(4), repeat=len(pairs)):
            # Four possibilities on each ordered pair, including both kinds of arc.
            arcs = [[p for p, b in zip(pairs, bits) if b & flag] for flag in (1, 2)]
            d = table(s, *arcs)
            r = tests(d)
            check_paths(d, r)
            stats["tables"] += 1
            for a in letters:
                g = complete(2, a)
                if a not in r.weight:
                    z = min(b for b in letters if (a, b) in r.weak and (b, b) in r.strict)
                    stuck = complete(2, z)
                    require(stuck in replies(s, r, g, 0, 1), "Cycle was unreachable")
                    require(stuck in replies(s, r, stuck, 0, 1), "Missing two-vertex loop")
                    stats["unsafe_letters"] += 1
                    continue
                p = chain(r, a)
                require(len(p) == r.weight[a]+1, "Wrong chain length")
                for i in range(1, len(p)):
                    require(r.weight[p[i]] == i, "Wrong section weight")
                    for j in range(1, i):
                        require((p[i], p[j]) in r.strict, "Missing marked path")
                stats["safe_letters"] += 1
            # Includes clean networks in otherwise unsafe tables.
            for m in range(1, 4):
                for g in starts(s, m):
                    if any(z not in r.weight for col in g for z in col):
                        continue
                    stats["safe_starts"] += 1
                    x = change(g, r.weight)
                    for a, v in options(g, 1):
                        y = triangle(x, a, v, x[-1][a]-1 if v else 0)
                        for f in replies(s, r, g, a, v):
                            z = change(f, r.weight)
                            require(len(z) == len(y) and all(
                                z[j][i] <= y[j][i] for j in range(len(z)) for i in range(j)),
                                "A weighted reply escapes the scalar cover")
                            stats["projected_replies"] += 1
            if len(r.weight) != s+1:
                continue
            stats["safe_tables"] += 1
            h = max(r.weight.values())
            for m in range(3):
                deadlines(s, r, m, h, stats)
            for m, x in product(range(3), range(2)):
                actual = brute(s, r, m, x, 5)
                expected = scalar_time(h, m, x, 5)
                require(actual is not None and actual == expected, "Clock mismatch")
                stats["maxima"] += 1
            # Replay scalar choices on a section of the weight map.
            p = chain(r, max(r.weight, key=r.weight.get))
            for x in starts(h, 3):
                g = change(x, p)
                for a, v in options(x, 1):
                    choices = set(replies(s, r, g, a, v))
                    for k in range(x[-1][a] if v else 1):
                        y = triangle(x, a, v, k)
                        require(change(y, p) in choices, "Cannot lift a free choice")
                        stats["lifted_choices"] += 1
    return dict(sorted(stats.items()))


def example():
    d = table(3, [(1, 2), (2, 1)], [(2, 3)])
    r = tests(d)
    g, h, k = complete(2, 1), complete(2, 3), complete(3, 0)
    require(height(d, g) == 2 and h in replies(3, r, g, 0, 1), "First copy")
    require(k in replies(3, r, h, 0, 2), "Second copy")
    require(brute(3, r, 2, 1, 5) == 5, "Five steps not attained")
    print("Example E.4.   1=p  2=q  3=r  0=blank")
    print("Weights", r.weight[1], r.weight[2], r.weight[3])
    print("Start", g)
    for t, (v, end) in enumerate([(1, h), (2, k), (0, k[:-1]), (0, k[:-2]), (0, ())], 1):
        require(end in replies(3, r, g, 0 if v else None, v), "Missing reply")
        print("Step", t, "digit", v, "gives", end)
        g = end
    connected = table(3, [*d.plain, (3, 1)], d.marked)
    isolated = table(4, d.plain, [*d.marked, (4, 4)])
    g = complete(2, 1)
    require(height(connected, g) is None and g in replies(3, tests(connected), g, 0, 1),
            "Failed to reproduce the loop")
    require(height(isolated, g) == 2 and height(isolated, complete(2, 4)) is None,
            "Irrelevant cycle changed the wrong start")
    print("With r to p the start repeats. An isolated marked loop leaves its height at 2.")


def invalid():
    d = table(1)
    g = complete(2, 1)
    for action in [lambda: table(1, [(0, 1)]), lambda: height(d, ((), ())),
                   lambda: height(d, complete(2, 2)),
                   lambda: list(replies(1, tests(d), g, 1, 1)),
                   lambda: triangle(g, 0, 1, 1)]:
        try:
            action()
        except ValueError:
            continue
        raise ValueError("Malformed input accepted")
    r = tests(d)
    require(g not in replies(1, r, g, 0, 1), "Ordinary rule permitted loop")
    weakened = Tests(r.weak, r.weak, r.weight)
    require(g in replies(1, weakened, g, 0, 1), "Weakened threshold did not break")
    print("Rejected five malformed inputs. Weakening the crossing test introduces a loop.")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--example", action="store_true", help="Show only the three-letter example and the decreasing budgets")
    args = ap.parse_args()
    example()
    falling()
    if not args.example:
        invalid()
        print(exhaustive())
        print("All finite checks passed. This enumeration does not verify an unbounded theorem.")


if __name__ == "__main__":
    main()
