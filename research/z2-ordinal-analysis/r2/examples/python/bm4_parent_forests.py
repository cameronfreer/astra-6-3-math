"""Expand raw BM4 parent forests and emit their step certificates."""

from collections import Counter
from itertools import product
from random import Random

from bm4_native_certificate_emitter import Copy, ancestry, check_numeric
from bm4_native_hardy_check import seed, step


def parents(matrix):
    _, parent = ancestry(matrix)
    return tuple(tuple(parent(j, k) for k in range(len(col))) for j, col in enumerate(matrix))


def depths(forest):
    result = []
    for col in forest:
        result.append(tuple(0 if p < 0 else result[p][k] + 1 for k, p in enumerate(col)))
    return tuple(result)


def pivot(forest):
    if forest:
        for row in reversed(range(len(forest[-1]))):
            if forest[-1][row] >= 0:
                return row, forest[-1][row]
    return -1, -1


def expand(forest, digit):
    if digit < 0:
        raise ValueError("Expected a natural expansion digit.")
    row, p = pivot(forest)
    if row < 0 or digit == 0:
        return forest[:-1]
    last = len(forest) - 1
    length = last - p
    result = list(forest[:p])
    for t in range(digit + 1):
        for x in range(p, last):
            copy = []
            for k, y in enumerate(forest[x]):
                if t and x == p and k < row:
                    y = forest[last][k] + (t - 1) * length
                elif y >= p:
                    y += t * length
                copy.append(y)
            result.append(tuple(copy))
    return tuple(result)


def direct_certificate(matrix, digit):
    return forest_certificate(parents(matrix), digit)


def forest_marks(forest):
    result = set()
    for j, col in enumerate(forest):
        for k, p in enumerate(col):
            while p >= 0:
                result.add((k, p, j))
                p = forest[p][k]
    return result


def nested(forest):
    if any(len(col) != len(forest[0]) or any(p < -1 or p >= j for p in col)
           for j, col in enumerate(forest)):
        return False
    marks = forest_marks(forest)
    return all(k == 0 or p < 0 or (k - 1, p, j) in marks
               for j, col in enumerate(forest) for k, p in enumerate(col))


def realizable(forest):
    if not nested(forest):
        return False
    ancestors = forest_marks(forest)
    for x, col in enumerate(forest):
        for k, y in enumerate(col):
            if y < 0:
                continue
            z = forest[x][k-1] if k else x-1
            while z != y:
                if z < 0 or (k, y, z) not in ancestors:
                    return False
                z = forest[z][k-1] if k else z-1
    return True


def forest_certificate(forest, digit):
    if not forest or digit < 0 or not nested(forest):
        raise ValueError("Expected a nonempty nested forest and a natural digit.")
    row, p = pivot(forest)
    last = len(forest) - 1
    marks = forest_marks(forest)
    names = tuple(range(1, last + 2))
    lines = [("bounded", j) for j in range(last + 1)]
    lines += [("order", i, j) for j in range(last + 1) for i in range(j)]
    lines += [("ancestor", k, i, j) for k, i, j in sorted(marks)]
    if row < 0 or digit == 0:
        return [], names[:-1], names[-1], lines

    requests = []
    lower, upper = names[:p], names[p:last]
    length = len(upper)
    for t in range(digit):
        first = last + 2 + t * length
        images = tuple(range(first, first + length))
        requests.append(Copy(row, names[p], names[last], lower, upper, images))
        lines.append(("prepare", t))
        for j in range(length):
            lines.append(("imageBound", t, j))
            lines.extend(("prefixOrder", t, i, j) for i in range(len(lower)))
            lines.extend(("inside", t, i, j, 0) for i in range(j))
        lower += images

    output = lower + upper
    for name in lower[p:]:
        lines.append(("trans", 0, name, names[p], names[last]))
        for u in upper[1:]:
            lines.append(("trans", 0, name, names[p], u))
    for t in range(digit + 1):
        for x in range(p, last):
            for k, y in enumerate(forest[x]):
                if t and x == p and k < row:
                    u = forest[last][k]
                    lines.append(("boundary", t - 1, u - p, k))
                    if t < digit:
                        lines.append(("prefixRow", t, u + (t - 1) * length, 0, k))
                elif t == digit:
                    continue  # Noncrossing parents are original input marks.
                elif y >= p:
                    lines.append(("inside", t, y - p, x - p, k + 1))
                elif y >= 0:
                    lines.append(("prefixRow", t, y, x - p, k))

    target = expand(forest, digit)
    for j, col in enumerate(target):
        for k, y in enumerate(col):
            if y >= 0:
                z = target[y][k]
                while z >= 0:
                    lines.append(("trans", k + 1, output[z], output[y], output[j]))
                    y, z = z, target[z][k]
    return requests, output, names[last], lines


def replay(matrix, digit):
    """Verify all finite premises using local names and independently computed target ancestry."""
    target = step(matrix, digit)
    assert target != matrix
    return replay_marks(len(matrix), ancestry(matrix)[0], len(target), ancestry(target)[0],
                        direct_certificate(matrix, digit))


def replay_marks(width, marks, target_width, target_marks, certificate):
    copies, output, bound, lines = certificate
    facts, ready = set(), set()
    for op, *args in lines:
        if op == "bounded":
            j, = args
            assert 0 <= j < width
            fact = 0, j + 1, 0
        elif op == "order":
            i, j = args
            assert 0 <= i < j < width
            fact = 0, i + 1, j + 1
        elif op == "ancestor":
            k, i, j = args
            assert (k, i, j) in marks
            fact = k + 1, i + 1, j + 1
        elif op == "trans":
            s, x, y, z = args
            assert (s, x, y) in facts and (s, y, z) in facts
            fact = s, x, z
        else:
            t, *operands = args
            r = copies[t]
            if op == "prepare":
                assert (r.row + 1, r.lo, r.hi) in facts
                assert all((0, x, r.lo) in facts for x in r.lower)
                assert all((y == r.lo or (0, r.lo, y) in facts)
                           and (0, y, r.hi) in facts for y in r.upper)
                assert min(r.images) > max((r.hi, r.lo, *r.lower, *r.upper))
                ready.add(t)
                continue
            assert t in ready
            if op == "imageBound":
                j, = operands
                fact = 0, r.images[j], r.lo
            elif op == "prefixOrder":
                i, j = operands
                fact = 0, r.lower[i], r.images[j]
            elif op == "prefixRow":
                i, j, k = operands
                assert (k + 1, r.lower[i], r.upper[j]) in facts
                fact = k + 1, r.lower[i], r.images[j]
            elif op == "inside":
                i, j, s = operands
                assert (s, r.upper[i], r.upper[j]) in facts
                fact = s, r.images[i], r.images[j]
            elif op == "boundary":
                j, k = operands
                assert k < r.row and (k + 1, r.upper[j], r.hi) in facts
                fact = k + 1, r.images[j], r.lo
            else:
                raise AssertionError(op)
        facts.add(fact)
    assert target_width == len(output)
    assert (0, bound, 0) in facts and all((0, x, bound) in facts for x in output)
    assert all((0, output[i], output[j]) in facts for j in range(len(output)) for i in range(j))
    assert all((k + 1, output[i], output[j]) in facts for k, i, j in target_marks)
    return Counter(line[0] for line in lines)


def main():
    seen, counts = set(), Counter()
    for h in range(1, 5):
        for history in product(range(3), repeat=5):
            matrix = seed(h)
            for d in history:
                if not matrix or len(matrix) > 16:
                    break
                if (matrix, d) not in seen:
                    after = step(matrix, d)
                    forest = expand(parents(matrix), d)
                    assert forest == parents(after) and depths(forest) == after
                    counts.update(replay(matrix, d))
                    seen.add((matrix, d))
                matrix = step(matrix, d)
    exhaustive = 0
    for h, alphabet in ((2, 3), (3, 2)):
        for values in product(range(alphabet), repeat=4*h):
            matrix = tuple(values[i:i+h] for i in range(0, len(values), h))
            forest = parents(matrix)
            assert realizable(forest) and parents(depths(forest)) == forest
            for digit in range(4):
                assert expand(forest, digit) == parents(step(matrix, digit))
                exhaustive += 1
    rng = Random(41)
    for i in range(10000):
        h = rng.randrange(1, 5)
        matrix = tuple(tuple(rng.randrange(5) for _ in range(h)) for _ in range(rng.randrange(2, 11)))
        digit = 2
        assert expand(parents(matrix), digit) == parents(step(matrix, digit))
        if i < 1000:
            counts.update(replay(matrix, digit))
    for _ in range(3000):
        height = rng.randrange(1, 5)
        forest = []
        for j in range(rng.randrange(1, 10)):
            possible = list(range(j))
            col = []
            for k in range(height):
                p = rng.choice([-1] + possible)
                col.append(p)
                possible = []
                while p >= 0:
                    possible.append(p)
                    p = forest[p][k]
            forest.append(tuple(col))
        forest = tuple(forest)
        assert realizable(forest) == (parents(depths(forest)) == forest)
        digit = rng.randrange(4)
        target = expand(forest, digit)
        assert nested(forest) and nested(target) and target != forest
        counts.update(replay_marks(len(forest), forest_marks(forest), len(target),
                                   forest_marks(target), forest_certificate(forest, digit)))
    crossing_roots = ((-1,), (-1,), (0,))
    assert nested(crossing_roots) and not realizable(crossing_roots)
    check_numeric(seed(1), 1, compiler=direct_certificate)
    check_numeric(((0,), (0,), (0,)), 2, compiler=direct_certificate)
    print(f"{len(seen)} generated moves; {exhaustive} exhaustive comparisons; 10000 random rectangles; 1000 random certificate replays.")
    print(f"3000 free forest replays; {counts['boundary']} boundary line uses; two numerical proof-table checks.")


if __name__ == "__main__":
    main()
